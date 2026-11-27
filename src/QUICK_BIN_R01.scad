// QUICK BIN R01 — parametric fast-print storage bin, mm
// Select solid_vase=true for slicer Spiral Vase mode, false for a hollow mesh.
/* [Dimensions] */
width = 150;
depth = 100;
height = 60;
wall = 1.1;
bottom = 1.2;
/* [Ribs] */
rib_depth = 2;
corner = 5;
long_ribs = 6;
short_ribs = 4;
/* [Export] */
solid_vase = false;
/* [Hidden] */
$fn = 48;
function mix(a,b,t) = a+(b-a)*t;
function rib_edge(a,b,n) = let(v=b-a, normal=[v.y,-v.x]/norm(v))
    concat([for(i=[0:n-1], k=[0:4])
        mix(a,b,(i+[0,.18,.40,.60,.82][k])/n) + normal * (k==2||k==3 ? rib_depth : 0)], [b]);
x=width/2-rib_depth;
y=depth/2-rib_depth;
assert(width>2*(rib_depth+corner+wall) && depth>2*(rib_depth+corner+wall));
assert(height>bottom && wall>0 && bottom>0 && rib_depth>0 && corner>0);
assert(long_ribs>=1 && short_ribs>=1 && floor(long_ribs)==long_ribs && floor(short_ribs)==short_ribs);
outline=concat(
    rib_edge([-x+corner,-y],[x-corner,-y],long_ribs),
    rib_edge([x,-y+corner],[x,y-corner],short_ribs),
    rib_edge([x-corner,y],[-x+corner,y],long_ribs),
    rib_edge([-x,y-corner],[-x,-y+corner],short_ribs));
module profile(){polygon(outline);}
if(solid_vase) linear_extrude(height=height) profile();
else difference(){
    linear_extrude(height=height) profile();
    translate([0,0,bottom]) linear_extrude(height=height-bottom+0.1) offset(delta=-wall) profile();
}
