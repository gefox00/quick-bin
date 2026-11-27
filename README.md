# QUICK BIN

A parametric, fast-print storage container designed for wide extrusion lines and minimal material usage.

## Rev.01 — prototype / 試作版

薄肉の波板側壁で剛性を確保し、造形時間を短縮することを目指す収納コンテナ。実際の高速化効果は未測定。

| Parameter | Default |
| --- | --- |
| Outside dimensions | 150 × 100 × 60 mm |
| Wall (hollow model) | 1.1 mm nominal |
| Bottom (hollow model) | 1.2 mm |
| Rib depth | 2 mm |
| Material | PLA suggested |

## Files

- [OpenSCAD source](src/QUICK_BIN_R01.scad) — editable parameters, no external libraries.
- [Vase STL](models/QUICK_BIN_R01_vase.stl) — solid input mesh for Spiral Vase mode.
- [Hollow STL](models/QUICK_BIN_R01_hollow.stl) — pre-modeled open container for ordinary slicing.

## Printing

Starting settings for Bambu Lab P2S with a 0.8 mm nozzle:

| Setting | Vase variant |
| --- | --- |
| Spiral Vase | On |
| Line width | 1.1 mm |
| Layer height | 0.4 mm |
| Bottom layers | 3 |
| Top layers / infill | 0 |

For the hollow variant, use normal slicing with Spiral Vase off; inspect the toolpaths for continuous walls and a fully closed bottom. Adjust speed to the calibrated maximum volumetric flow of the filament, and check first-layer settings.

## Customize / 寸法変更

Open the SCAD file in OpenSCAD. Set width, depth, height, wall, bottom and rib parameters. Set solid_vase to true for the vase model or false for the hollow model. Render (F6) and export STL. Units: mm.

## Validation and limitations

- Both supplied STL meshes: measured bounding box 150 × 100 × 60 mm; watertight and consistently oriented in mesh inspection.
- Hollow mesh volume: approximately 48.54 cm³ (about 60.2 g at PLA density 1.24 g/cm³; not a slicer result).
- Slicing, physical printing, load testing and timing comparison are not yet verified.
- No lid or positive stacking mechanism in Rev.01.
- Not intended as a certified load-bearing or food-contact container.

See [CHANGELOG](CHANGELOG.md) for revision history.
