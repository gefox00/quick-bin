// QUICK BIN R02 - parametric stacking guide, millimetres.
/* [Dimensions] */
width=150;
depth=100;
height=60;
wall=1.1;
bottom=1.2;
/* [Ribs] */
rib_depth=2;
corner=5;
long_ribs=6;
short_ribs=4;
/* [Stacking] */
clearance=0.6; // normal clearance per side at guide
guide_height=2;
chamfer_height=2;
/* [Export] */
solid_vase=false;
/* [Hidden] */
function mix(a,b,t)=a+(b-a)*t;
function rib_edge(a,b,n)=let(v=b-a,normal=[v.y,-v.x]/norm(v)) concat([for(i=[0:n-1],k=[0:4]) mix(a,b,(i+[0,.18,.40,.60,.82][k])/n)+normal*(k==2||k==3?rib_depth:0)],[b]);
x=width/2-rib_depth;
y=depth/2-rib_depth;
outline=concat(rib_edge([-x+corner,-y],[x-corner,-y],long_ribs),rib_edge([x,-y+corner],[x,y-corner],short_ribs),rib_edge([x-corner,y],[-x+corner,y],long_ribs),rib_edge([-x,y-corner],[-x,-y+corner],short_ribs));
function left(v)=[-v.y,v.x]/norm(v);
function inset(p,d)=let(n=len(p)) [for(i=[0:n-1]) let(a=left(p[i]-p[(i+n-1)%n]),b=left(p[(i+1)%n]-p[i])) p[i]+d*(a+b)/(1+a*b)];
step=wall+clearance;
transition=guide_height+chamfer_height;
function inset_at(z)=step*max(0,min(1,(transition-z)/chamfer_height));
assert(width>2*(rib_depth+corner+wall+step) && depth>2*(rib_depth+corner+wall+step));
assert(wall>0 && bottom>0 && bottom<guide_height && guide_height>0 && chamfer_height>=step && height>transition && clearance>0);
assert(rib_depth>0 && corner>0 && long_ribs>=1 && short_ribs>=1 && floor(long_ribs)==long_ribs && floor(short_ribs)==short_ribs);
// A single continuous perimeter; no separate ring, support or horizontal ledge.
module loft(levels){
 n=len(outline); m=len(levels);
 polyhedron(points=[for(l=levels,p=inset(outline,l[1])) [p.x,p.y,l[0]]],faces=concat([[for(i=[0:n-1]) i]],[for(k=[0:m-2],i=[0:n-1]) let(j=(i+1)%n) [k*n+i,(k+1)*n+i,(k+1)*n+j,k*n+j]],[[for(i=[n-1:-1:0]) (m-1)*n+i]]),convexity=10);
}
module outside(){loft([[0,step],[guide_height,step],[transition,0],[height,0]]);}
if(solid_vase) outside();
else difference(){outside();loft([[bottom,wall+step],[guide_height,wall+step],[transition,wall],[height+0.1,wall]]);}
