# Parametric L-bracket (OpenSCAD)

A fully parametric right-angle mounting bracket modelled in OpenSCAD. Every
feature — leg length, width, wall thickness, inner fillet, and the mounting
holes with counterbores — is driven by named parameters at the top of
[`bracket.scad`](bracket.scad), so the part re-solves itself when you change a
value.

## Parameters

| Parameter | Meaning | Default |
|---|---|---|
| `leg_length` | length of each arm from the inside corner (mm) | 60 |
| `leg_width` | width / depth of the bracket (mm) | 40 |
| `thickness` | wall thickness of both legs (mm) | 5 |
| `fillet_radius` | inner blend radius at the corner (0 = sharp) | 8 |
| `hole_d` | through-hole diameter — M5 clearance | 5 |
| `counterbore_d` / `counterbore_h` | screw-head recess | 9.5 / 2.5 |
| `holes_per_leg` | evenly spaced holes down each arm | 2 |
| `edge_margin` | gap from the leg end to the outer holes | 12 |

## Render

```bash
# preview in the GUI
openscad bracket.scad

# or export an STL from the command line
openscad -o bracket.stl bracket.scad
```

The Customizer panel (Window → Customizer) exposes every parameter as a slider
thanks to the `/* [section] */` annotations.

## Design notes

- The fillet is a quarter-cylinder subtracted from a corner block, unioned into
  the inside angle — this keeps the blend manifold for 3D printing.
- Counterbores open on the **top** face of each leg so M5 socket-head screws sit
  flush.
- Holes are laid out symmetrically: `holes_per_leg` points spread between
  `edge_margin` and `leg_length - edge_margin`.
