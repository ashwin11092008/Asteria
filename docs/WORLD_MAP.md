# Asteria — World Map

## Geography

Asteria is a fictional island nation with ten major regions. The region names and landmarks are original fictional locations. Their environments borrow broad visual inspiration from different world climates and settlement traditions; they are not intended to depict real villages.

The map is designed as one connected open world. Roads, trails, river crossings and coast paths should make travel between regions feel continuous.

## Region overview

| Region | Biome | Settlement identity | Current control |
|---|---|---|---|
| Frostmere | Snowy pine forest | Logging village | Independent |
| Natsuhara | Misty highlands | Mountain village | Laser |
| Qamar Oasis | Arid desert | Oasis trading town | Laser |
| Kijani Vale | Savanna grassland | Farming village | Independent |
| Brambleford | Temperate countryside | River and farming village | Laser |
| Redstone Crossing | Red canyon badlands | Mining and railway town | Laser |
| San Paloma | Tropical coast | Fishing harbour | Laser |
| Velmora | Mediterranean hills | Hillside village | Independent |
| Tembeka Marsh | Tropical wetlands | Marsh settlement | Independent |
| Luma Bay | Coastal urban | Capital and port city | Laser |

## Schematic layout

North is at the top. This diagram is a planning guide, not a final navigable map.

```text
                              NORTH

      FROSTMERE          NATSUHARA          QAMAR OASIS
          |                  |                   |
          |                  |                   |
      KIJANI VALE ------ BRAMBLEFORD ------ REDSTONE CROSSING
          |                  |                   |
          |                  |                   |
      SAN PALOMA ---------- VELMORA -------- TEMBEKA MARSH
                              |
                              |
                            LUMA BAY

                              SOUTH
```

## Region positions

The JSON file `data/regions.json` stores approximate X/Z positions in metres. Negative Z is north. These are initial planning coordinates and may change after terrain tests.

## Brambleford — first playable region

Brambleford is the first region to prototype because it offers several useful environment types in a compact space:
- A central market square.
- A river and stone bridge.
- A working mill.
- Farms and open fields.
- A few wooded paths.
- A gentle hill that can serve as a visible landmark.

The first terrain scene is a 320 m square procedural test area. It is only a terrain foundation; it is not yet the finished Brambleford map. The town layout, river, bridge, buildings, vegetation, roads and navigation paths will be added in later milestones.

## Region design rules

Each region needs:
1. A recognisable silhouette and colour palette.
2. One main settlement and at least two smaller points of interest.
3. A local occupation or resource identity.
4. A natural route to at least two neighbouring regions.
5. A small set of named residents with daily routines.
6. A local story that is not simply “defeat the boss”.

## Travel and streaming

The final world should be divided into manageable chunks. Load nearby terrain and important NPCs, and reduce simulation detail for distant areas. Do not build the entire island as one extremely dense mesh.

The first prototype intentionally uses a small local terrain mesh to make early testing easier on integrated graphics.
