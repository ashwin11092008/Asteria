extends Node3D

@export_range(32, 256, 1) var subdivisions: int = 112
@export_range(100.0, 600.0, 10.0) var terrain_size: float = 320.0
@export_range(2.0, 30.0, 0.5) var height_scale: float = 11.0

var terrain_noise := FastNoiseLite.new()


func _ready() -> void:
	_build_terrain()
	_build_water()
	_build_lighting()
	_build_camera()


func _build_terrain() -> void:
	var terrain_mesh := _create_terrain_mesh()
	var terrain_body := StaticBody3D.new()
	terrain_body.name = "TerrainBody"
	add_child(terrain_body)

	var terrain_instance := MeshInstance3D.new()
	terrain_instance.name = "TerrainMesh"
	terrain_instance.mesh = terrain_mesh

	var terrain_material := StandardMaterial3D.new()
	terrain_material.vertex_color_use_as_albedo = true
	terrain_material.roughness = 1.0
	terrain_instance.material_override = terrain_material
	terrain_body.add_child(terrain_instance)

	var terrain_collision := CollisionShape3D.new()
	terrain_collision.name = "TerrainCollision"
	terrain_collision.shape = terrain_mesh.create_trimesh_shape()
	terrain_body.add_child(terrain_collision)


func _create_terrain_mesh() -> ArrayMesh:
	terrain_noise.seed = 4182
	terrain_noise.frequency = 0.014
	terrain_noise.fractal_octaves = 4
	terrain_noise.fractal_gain = 0.48
	terrain_noise.fractal_lacunarity = 2.0

	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)

	var half_size := terrain_size * 0.5
	var step_size := terrain_size / float(subdivisions)

	for z_index in range(subdivisions):
		for x_index in range(subdivisions):
			var x0 := -half_size + float(x_index) * step_size
			var x1 := x0 + step_size
			var z0 := -half_size + float(z_index) * step_size
			var z1 := z0 + step_size

			var p00 := Vector3(x0, _height_at(x0, z0, half_size), z0)
			var p10 := Vector3(x1, _height_at(x1, z0, half_size), z0)
			var p01 := Vector3(x0, _height_at(x0, z1, half_size), z1)
			var p11 := Vector3(x1, _height_at(x1, z1, half_size), z1)

			_add_vertex(surface, p00)
			_add_vertex(surface, p01)
			_add_vertex(surface, p10)

			_add_vertex(surface, p10)
			_add_vertex(surface, p01)
			_add_vertex(surface, p11)

	surface.generate_normals()
	return surface.commit()


func _height_at(x: float, z: float, half_size: float) -> float:
	var edge_x: float = 1.0 - absf(x) / half_size
	var edge_z: float = 1.0 - absf(z) / half_size
	var island_falloff: float = clampf(minf(edge_x, edge_z) * 4.0, 0.0, 1.0)

	var broad_height := terrain_noise.get_noise_2d(x, z) * height_scale
	var detail_height := terrain_noise.get_noise_2d(x + 71.0, z - 29.0) * height_scale * 0.22

	return (broad_height + detail_height) * island_falloff - (1.0 - island_falloff) * 3.6


func _add_vertex(surface: SurfaceTool, point: Vector3) -> void:
	surface.set_color(_color_for_height(point.y))
	surface.add_vertex(point)


func _color_for_height(height: float) -> Color:
	if height < -1.2:
		return Color(0.72, 0.66, 0.47)
	if height < 2.0:
		return Color(0.28, 0.43, 0.24)
	if height < 6.0:
		return Color(0.22, 0.36, 0.21)
	return Color(0.39, 0.39, 0.34)


func _build_water() -> void:
	var water := MeshInstance3D.new()
	water.name = "SurroundingWater"

	var water_mesh := PlaneMesh.new()
	water_mesh.size = Vector2(terrain_size * 1.5, terrain_size * 1.5)
	water.mesh = water_mesh
	water.position.y = -2.8

	var water_material := StandardMaterial3D.new()
	water_material.albedo_color = Color(0.12, 0.27, 0.34)
	water_material.roughness = 0.38
	water_material.metallic = 0.05
	water.material_override = water_material

	add_child(water)


func _build_lighting() -> void:
	var sun := DirectionalLight3D.new()
	sun.name = "Sun"
	sun.rotation_degrees = Vector3(-52.0, -28.0, 0.0)
	sun.light_energy = 1.15
	sun.shadow_enabled = true
	add_child(sun)

	var world_environment := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color(0.48, 0.69, 0.82)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.76, 0.79, 0.82)
	environment.ambient_light_energy = 0.7
	world_environment.environment = environment
	add_child(world_environment)


func _build_camera() -> void:
	var camera := Camera3D.new()
	camera.name = "OverviewCamera"
	camera.position = Vector3(0.0, 116.0, 150.0)
	camera.rotation_degrees = Vector3(-38.0, 0.0, 0.0)
	camera.fov = 58.0
	camera.current = true
	add_child(camera)
