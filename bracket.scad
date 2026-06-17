// Parametric L-bracket
// All dimensions in millimetres. Tweak the parameters below and the whole
// part (legs, fillet, mounting holes, counterbores) regenerates.

/* [Overall size] */
leg_length   = 60;   // length of each arm from the inside corner
leg_width    = 40;   // width of the bracket (the depth you see from the front)
thickness    = 5;    // wall thickness of both legs

/* [Fillet] */
fillet_radius = 8;    // inner radius where the two legs meet (0 = sharp corner)

/* [Mounting holes] */
hole_d        = 5;    // through-hole diameter (M5 clearance)
counterbore_d = 9.5;  // counterbore diameter for the screw head
counterbore_h = 2.5;  // counterbore depth
holes_per_leg = 2;    // evenly spaced along each leg
edge_margin   = 12;   // distance from the leg end to the first/last hole

$fn = 64; // curve smoothness

module leg(length) {
    // one arm lying along +X, standing up in +Z by `thickness`
    cube([length, leg_width, thickness]);
}

module fillet() {
    // quarter-cylinder that blends the inside corner
    if (fillet_radius > 0)
        translate([thickness, 0, thickness])
            rotate([-90, 0, 0])
                difference() {
                    cube([fillet_radius, thickness, fillet_radius]);
                    translate([fillet_radius, -1, fillet_radius])
                        rotate([-90, 0, 0])
                            cylinder(h = thickness + 2, r = fillet_radius);
                }
}

module hole_column(length) {
    // place `holes_per_leg` holes down the centreline of a leg
    span = length - 2 * edge_margin;
    step = holes_per_leg > 1 ? span / (holes_per_leg - 1) : 0;
    for (i = [0 : holes_per_leg - 1]) {
        x = edge_margin + i * step;
        translate([x, leg_width / 2, -1]) {
            cylinder(h = thickness + 2, d = hole_d);
            // counterbore opens on the top face
            translate([0, 0, thickness - counterbore_h + 1])
                cylinder(h = counterbore_h + 1, d = counterbore_d);
        }
    }
}

module bracket() {
    difference() {
        union() {
            leg(leg_length);                       // horizontal arm
            rotate([0, -90, 0]) leg(leg_length);   // vertical arm
            fillet();
        }
        // holes in the horizontal arm
        hole_column(leg_length);
        // holes in the vertical arm
        rotate([0, -90, 0]) hole_column(leg_length);
    }
}

bracket();
