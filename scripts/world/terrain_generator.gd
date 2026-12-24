extends Node3D

@export_range(32, 256, 1) var subdivisions: int = 112
@export_range(100.0, 600.0, 10.0) var terrain_size: float = 320.0
@export_range(2.0, 30.0, 0.5) var height_scale: float = 8.0

var terrain_noise := FastNoiseLite.new()


func _ready() -> void:
	_build_terrain()
	_build_water()
	_build_lighting()
	_build_camera()


func _build_terrain() -> void:
	var terrain_mesh: ArrayMesh = _create_terrain_mesh()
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
	terrain_noise.frequency = 0.010
	terrain_noise.fractal_octaves = 4
	terrain_noise.fractal_gain = 0.48
	terrain_noise.fractal_lacunarity = 2.0

	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)

	var half_size: float = terrain_size * 0.5
	var step_size: float = terrain_size / float(subdivisions)

	for z_index in range(subdivisions):
		for x_index in range(subdivisions):
			var x0: float = -half_size + float(x_index) * step_size
			var x1: float = x0 + step_size
			var z0: float = -half_size + float(z_index) * step_size
			var z1: float = z0 + step_size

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
	var distance_ratio: float = Vector2(x, z).length() / half_size

	# Keep a wide central land area above sea level, then blend into the ocean floor.
	var shore_progress: float = clampf((distance_ratio - 0.70) / 0.26, 0.0, 1.0)
	var shore_blend: float = shore_progress * shore_progress * (3.0 - 2.0 * shore_progress)

	var broad_height: float = terrain_noise.get_noise_2d(x, z) * height_scale
	var detail_height: float = terrain_noise.get_noise_2d(x + 71.0, z - 29.0) * height_scale * 0.22
	var land_height: float = 18.0 + broad_height + detail_height
	var ocean_floor_height: float = -18.0

	return lerpf(land_height, ocean_floor_height, shore_blend)


func _add_vertex(surface: SurfaceTool, point: Vector3) -> void:
	surface.set_color(_color_for_height(point.y))
	surface.add_vertex(point)


func _color_for_height(height: float) -> Color:
	if height < 2.0:
		return Color(0.82, 0.74, 0.53)
	if height < 13.0:
		return Color(0.34, 0.56, 0.30)
	if height < 23.0:
		return Color(0.23, 0.44, 0.25)
	return Color(0.48, 0.47, 0.42)


func _build_water() -> void:
	var water := MeshInstance3D.new()
	water.name = "SurroundingWater"

	var water_mesh := PlaneMesh.new()
	water_mesh.size = Vector2(terrain_size * 1.75, terrain_size * 1.75)
	water.mesh = water_mesh
	water.position.y = 0.0

	var water_material := StandardMaterial3D.new()
	water_material.albedo_color = Color(0.08, 0.28, 0.42)
	water_material.roughness = 0.32
	water_material.metallic = 0.02
	water.material_override = water_material

	add_child(water)


func _build_lighting() -> void:
	var sun := DirectionalLight3D.new()
	sun.name = "Sun"
	sun.rotation_degrees = Vector3(-52.0, -28.0, 0.0)
	sun.light_energy = 1.25
	sun.shadow_enabled = true
	add_child(sun)

	var world_environment := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color(0.48, 0.69, 0.82)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.82, 0.86, 0.88)
	environment.ambient_light_energy = 0.8
	world_environment.environment = environment
	add_child(world_environment)


func _build_camera() -> void:
	var camera := Camera3D.new()
	camera.name = "OverviewCamera"
	camera.position = Vector3(0.0, 190.0, 220.0)
	camera.rotation_degrees = Vector3(-43.0, 0.0, 0.0)
	camera.fov = 58.0
	camera.current = true
	add_child(camera)
