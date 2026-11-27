// QUICK BIN TAG R01 - adhesive retrofit, top-loading paper label (mm)
/* [Paper] */
paper_width = 50;
paper_height = 20;
side_clearance = 0.3;
slot_depth = 0.8;
/* [Holder] */
side = 1.7;
back = 1.4;
front = 1.2;
lip = 3.5;
stop = 2;
headroom = 1;
notch_width = 16;
notch_height = 4;
/* [Hidden] */
W = paper_width+2*side_clearance+2*side;
H = paper_height+stop+headroom;
D = back+slot_depth+front;
assert(paper_width>2*lip && paper_height>notch_height && slot_depth>0 && side>0 && back>0 && front>0 && lip>side_clearance && stop>0 && headroom>=0 && notch_width>0 && notch_width<W-2*(side+lip));
// Z is up: print standing on the closed bottom edge; add a brim.
union(){
    difference(){
        cube([W,back,H]);
        translate([(W-notch_width)/2,-0.1,H-notch_height]) cube([notch_width,back+0.2,notch_height+0.1]);
    }
    cube([W,D,stop]);
    cube([side,D,H]);
    translate([W-side,0,0]) cube([side,D,H]);
    translate([0,back+slot_depth,0]) cube([side+lip,front,H]);
    translate([W-side-lip,back+slot_depth,0]) cube([side+lip,front,H]);
}
