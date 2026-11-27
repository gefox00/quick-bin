// QUICK BIN R03 - complementary XY waves and stacking guide, millimetres.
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
function rib_edge(a,b,n)=let(v=b-a,normal=[v.y,-v.x]/norm(v)) concat([for(i=[0:n-1],k=[0:5]) mix(a,b,(i+[0,.125,.375,.5,.625,.875][k])/n)+normal*rib_depth*[.5,1,1,.5,0,0][k]],[b+normal*rib_depth/2]);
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
function ring(l)=[for(p=inset(outline,l[1])) [p.x,p.y,l[0]]];
function sides(n,m,start=0,flip=false)=[for(k=[0:m-2],i=[0:n-1]) let(j=(i+1)%n,a=start+k*n+i,b=start+(k+1)*n+i,c=start+(k+1)*n+j,d=start+k*n+j) each (flip?[[c,b,a],[d,c,a]]:[[a,b,c],[a,c,d]])];
outer_levels=[[0,step],[guide_height,step],[transition,0],[height,0]];
inner_levels=[[bottom,wall+step],[guide_height,wall+step],[transition,wall],[height,wall]];
module body(hollow){
 n=len(outline); m=len(outer_levels); q=m*n;
 polyhedron(points=concat([for(l=outer_levels) each ring(l)],hollow?[for(l=inner_levels) each ring(l)]:[]),faces=concat([[for(i=[0:n-1]) i]],sides(n,m),hollow?concat([[for(i=[n-1:-1:0]) q+i]],sides(n,m,q,true),[for(i=[0:n-1]) let(j=(i+1)%n,a=(m-1)*n+i,b=(m-1)*n+j,c=q+(m-1)*n+j,d=q+(m-1)*n+i) each [[c,b,a],[d,c,a]]]):[[for(i=[n-1:-1:0]) (m-1)*n+i]]),convexity=10);
}
body(!solid_vase);
