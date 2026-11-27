# QUICK BIN

A parametric, fast-print storage container designed for wide extrusion lines and minimal material usage.

## Rev.03 — XY nesting / 横並び面合わせ（試作版）

- [SCAD](src/QUICK_BIN_R03.scad) · [Vase STL](models/QUICK_BIN_R03_vase.stl) · [Hollow STL](models/QUICK_BIN_R03_hollow.stl)
- Complementary corrugations: opposite faces differ by half a period in both X and Y. Default outside dimensions remain 150 × 100 × 60 mm.
- Nominal grid pitch 148.6 × 98.6 mm (0.6 mm axial clearance, 2 mm wave depth). Calculated minimum Euclidean gap is about 0.562 mm in X and 0.566 mm in Y. Adjacent and diagonal default footprints do not overlap.
- Same revision and dimensions: vertical guide retained (2 mm straight + 2 mm taper, nominal 0.6 mm normal clearance). 180° rotation preserves the profile. **Rev.01/02 and Rev.03 are not guaranteed to stack; default R02/R03 guide sections interfere.**
- Direct closed polyhedron construction avoids a CGAL boolean failure observed with the earlier loft-difference approach. Both default OpenSCAD STL exports and a 180 × 120 mm / seven-long-rib hollow variant checked for bounds, watertightness and winding. Repository STL meshes independently generated from the same profile and checked for topology, bounds and volume.
- Hollow volume approximately 47.88 cm³ (59.4 g at 1.24 g/cm³). Physical print, fit, loading and vase toolpaths remain untested.
- Adjacent pitch applies to bare containers of identical dimensions and parameters; installed tags or other accessories may need additional spacing.

## Rev.02 — stacking guide / スタッキング対応（試作版）

- [SCAD](src/QUICK_BIN_R02.scad) · [Vase STL](models/QUICK_BIN_R02_vase.stl) · [Hollow STL](models/QUICK_BIN_R02_hollow.stl)
- Same outside dimensions: 150 × 100 × 60 mm. Rev.01 files are retained below.
- Inset base follows the opening's corrugated profile. Nominal clearance: 0.6 mm per side, inset: 1.7 mm.
- Straight guide height: 2 mm; outward chamfer: 2 mm high. No separate feet or horizontal ledge. Seating occurs on the chamfer (nominal insertion about 2.7 mm), not on a flat load-bearing shoulder.
- Same nominal wall and floor: 1.1 mm and 1.2 mm. The chamfer has a thinner normal wall than the vertical wall.
- Default Rev.01 opening and Rev.02 guide match in section; default STL bounds and manifold winding checked. A 180 × 120 mm / seven-long-rib variant was also rendered from SCAD.
- Hollow mesh volume approximately 47.53 cm³ (58.9 g at 1.24 g/cm³). Actual mass and print time depend on slicing.
- Vase model retains a single continuous external outline. Use the Rev.01 suggested vase settings as a starting point; verify that the slicer preserves the bottom transition, continuous wall and closed floor.
- Actual fit, load capacity, slicing, print quality and stack stability are untested. Clearance and guide/chamfer heights are editable. Extreme parameter combinations may produce invalid offset outlines; inspect exported geometry before printing.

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
- No lid or positive stacking mechanism in Rev.01. Rev.02 adds the guide described above.
- Not intended as a certified load-bearing or food-contact container.

See [CHANGELOG](CHANGELOG.md) for revision history.

## Accessories / 後付けアクセサリー

### Paper label holder Rev.01

- [OpenSCAD](accessories/label-holder/QUICK_BIN_TAG_R01.scad) · [STL](accessories/label-holder/QUICK_BIN_TAG_R01.stl)
- Top-loading 50 × 20 mm paper label; holder 54 × 23 × 3.4 mm (W × H × thickness).
- 0.8 mm slot depth, 0.3 mm clearance per side, open front, bottom stop and finger notch.
- Approx. 2.71 g PLA from mesh volume (excluding brim and adhesive).
- Print standing on its bottom edge, as exported; use a brim and inspect the slot in the slicer. Suggested initial setting: 0.4 or 0.6 mm nozzle, 0.2 mm layers, normal slicing, no supports planned. A 0.8 mm nozzle requires separate toolpath verification.
- Retrofit to Rev.01/02 with small pieces of double-sided tape on the outward rib crests, or compliant foam tape. Position the holder entirely below the rim (e.g. 8 mm below it); no rim hook, no bin modification.
- Default geometry rendered in OpenSCAD and checked for manifold topology, dimensions and positive volume. Physical paper fit, adhesion, slicing and stacking clearance are not yet tested.

