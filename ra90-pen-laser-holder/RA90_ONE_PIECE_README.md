# One-piece RA90 laser holder: prototype

Open `RA90_one_piece_holder.scad` in OpenSCAD. Select `part="assembly"` or
`"exploded"` and press F5 to inspect the complete setup. Select `"holder"` or
`"screw"` for individual parts and F6 before STL export. `tilt` changes pitch.

The holder and its 12.50 mm diameter by 38 mm long peg are one piece; the peg
slides directly into the RA90's nominal 1/2-inch (12.7 mm) bore. Loosen the
RA90's relevant thumbscrew, rotate the peg to set pitch, and retighten it. A
separate printed thumbscrew presses gently against the laser. There are no metal
inserts, nuts, or additional horizontal post in the holder.

The nominal laser bore is 19.60 mm (0.60 mm diametral clearance for a 19 mm
laser). The screw has a coarse 2 mm pitch, approximately 7.7 mm major diameter;
the mating thread cavity is approximately 8.3 mm at its major diameter. The
nominal radial thread clearance is 0.30 mm. These are starting allowances, not
guaranteed fits: print a test, remove stringing, and adjust `bore_clearance`,
`peg_d`, or `thread_clearance` to suit the printer.

Full setup: Edmund 19 mm laser; printed holder and printed thumbscrew; Thorlabs
RA90 or RA90/M; 1/2-inch vertical TR-series post; compatible post holder and
breadboard base with mounting screw; USB power/control and strain-relieved
cable. RA90 and support geometry in the assembly is schematic, not factory CAD.

Prototype only: the model has not been rendered, printed, or mechanically
tested. Verify thread engagement, fit to the actual RA90, peg strength and
clearance at the chosen angles. PETG or nylon is preferable to PLA for a loaded
clamp; orient the peg to avoid relying on weak layer adhesion and use a cable
support. Support the laser while loosening the RA90. Tighten the printed screw
only enough to prevent slipping; do not crush the laser or cover its aperture.
For 785 nm Class 3B operation follow your laser safety procedures.
