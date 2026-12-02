# 3D-printed pen laser holder for a Thorlabs RA90

This holder mounts a 19 mm cylindrical pen laser to a Thorlabs RA90 or RA90/M right-angle clamp. The holder body and mounting peg print as one piece. A separate printed thumbscrew retains the laser. The peg can rotate in the clamp to adjust the laser angle.

## Assembled holder

<img src="assembled.jpg" alt="White printed holder around a black pen laser, with its white peg seated in a black Thorlabs clamp" width="480">

- **Pen laser.** The black cylinder runs diagonally through the white holder. Its knurled body is visible below and to the left.
- **Printed holder and peg.** The white block surrounds the laser, and the short white cylinder extending to the right is the integral mounting peg.
- **Thorlabs clamp.** The black clamp receives the peg. The metal support post extends downward from the clamp assembly.

## Exploded CAD view

<img src="design.PNG" alt="OpenSCAD view showing the gray thumbscrew above the gold holder, a black laser through the bore, and the clamp on a support post" width="644">

- **Gold block and peg.** These form the single printed holder. The peg is 12.50 mm in diameter and 38 mm long in the model.
- **Gray thumbscrew.** The separate printed screw is shown above the threaded opening. It presses against the laser body.
- **Black cylinder and clamp.** The cylinder sits in the holder's 19.60 mm nominal bore. The clamp, post, and base illustrate how the holder mounts.

## Design files

| File | Contents |
| --- | --- |
| [RA90_holder.stl](RA90_holder.stl) | Printable holder body with integral peg |
| [RA90_screw.stl](RA90_screw.stl) | Printable retaining thumbscrew |
| [RA90_one_piece_holder.scad](RA90_one_piece_holder.scad) | Editable OpenSCAD model with assembly, exploded, and individual part views |
| [Original prototype notes](RA90_ONE_PIECE_README.md) | Design assumptions, fit adjustments, and setup details |

Print the holder and thumbscrew separately. The nominal bore allows 0.60 mm of diametral clearance around a 19 mm laser. Check the fit of the bore, peg, and threads on your print before mounting the laser. In OpenSCAD, adjust `laser_d`, `bore_clearance`, `peg_d`, or `thread_clearance` as needed.
