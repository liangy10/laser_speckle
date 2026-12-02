// One-piece 19 mm laser holder with integral RA90 peg and printed screw.
// Preliminary prototype, mm. Open in OpenSCAD, F5 preview, F6 render.
// part: "assembly", "exploded", "holder", "screw" or "print_layout".
part="exploded";
tilt=25; // assembly: nose-down degrees
$fn=80;
laser_d=19.0;
bore_clearance=0.6;  // total diameter clearance; measure printed bore
peg_d=12.50;         // 12.7 mm RA90 nominal bore; verify printer fit
peg_length=38;
pitch=2.0;
thread_length=12;
thread_clearance=0.30; // radial; hole grows and screw shrinks by 0.15 each

// Closed triangular helical ridge, blended into a root cylinder.
module thread_ridge(root_r, outer_r, length, p) {
 n=48;
 for(i=[0:ceil(length/p*n)-1]) {
  a=360*i/n; b=360*(i+1)/n;
  z=i*p/n; zz=(i+1)*p/n;
  polyhedron(points=[
   [root_r*cos(a),root_r*sin(a),z-0.72],
   [outer_r*cos(a),outer_r*sin(a),z],
   [root_r*cos(a),root_r*sin(a),z+0.72],
   [root_r*cos(b),root_r*sin(b),zz-0.72],
   [outer_r*cos(b),outer_r*sin(b),zz],
   [root_r*cos(b),root_r*sin(b),zz+0.72]],
   faces=[[0,2,1],[3,4,5],[0,1,4,3],[1,2,5,4],[2,0,3,5]],convexity=6);
 }
}
module thread_form(root_r, outer_r, length) {
 union(){
  translate([0,0,-0.73]) cylinder(h=length+1.46,r=root_r);
  thread_ridge(root_r-0.04,outer_r,length,pitch);
 }
}

module holder(){
 difference(){
  union(){
   // Laser passes along X; side peg points in -Y.
   translate([-15,-17,-15]) cube([30,34,30]);
   translate([0,-17,0]) rotate([90,0,0]) cylinder(h=peg_length,d=peg_d);
   // Fillet-like shoulder increases support at the peg root.
   hull(){translate([0,-17,0]) rotate([90,0,0]) cylinder(h=1,d=21);
          translate([0,-23,0]) rotate([90,0,0]) cylinder(h=1,d=peg_d);}
  }
  translate([-16,0,0]) rotate([0,90,0]) cylinder(h=32,d=laser_d+bore_clearance);
  // Vertical printed-thread hole, extending into the laser bore.
  translate([0,0,8]) thread_form(3.20+thread_clearance/2,4.00+thread_clearance/2,thread_length);
  // Entry lead-in for screw.
  translate([0,0,14]) cylinder(h=2,d1=8.3,d2=9.2);
 }
}
module screw(){
 union(){
  thread_form(3.20-thread_clearance/2,4.00-thread_clearance/2,thread_length);
  translate([0,0,thread_length]) cylinder(h=5,d=15,$fn=6);
  // Flat rounded-end pressure face: no sharp metal point.
  translate([0,0,-1.5]) cylinder(h=1.0,d=6);
 }
}
module laser(){
 color("#353b42") translate([-45,0,0]) rotate([0,90,0]) cylinder(h=90,d=19);
 color("silver") translate([-46,0,0]) rotate([0,90,0]) difference(){cylinder(h=1,d=19);translate([0,0,-.1])cylinder(h=1.2,d=6);}
 color("#14171a") translate([45,0,0]) rotate([0,90,0]) cylinder(h=20,d=4);
}
module ra90(){
 color("#292d31") difference(){
  hull() for(x=[-14,14]) translate([x,0,0]) cylinder(h=18,d=21,center=true);
  translate([-14,0,-12]) cylinder(h=24,d=13);
  translate([14,0,0]) rotate([90,0,0]) cylinder(h=30,d=13,center=true);
 }
 color("#141619") for(x=[-30,30]) translate([x,0,0]) rotate([0,90,0]) cylinder(h=6,d=16,center=true);
}
module assembly(ex=0){
 color("#bfc3c6") translate([-90,-80,-5]) cube([180,160,5]);
 color("#555b60") translate([-14,0,0]) cylinder(h=6,d=50);
 color("#777d82") translate([-14,0,6]) cylinder(h=65,d=25.4);
 color("silver") translate([-14,0,71]) cylinder(h=89,d=12.7);
 translate([0,0,150]) ra90();
 // Peg axis passes through RA90's transverse hole at x=14, z=150.
 translate([14,34+ex*35,150]) rotate([0,tilt,0]) {
  color("#e3a936") holder();
  translate([-ex*60,0,0]) laser();
  color("#d5dbe0") translate([0,0,10+ex*22]) screw();
 }
}
if(part=="holder") holder();
else if(part=="screw") screw();
else if(part=="print_layout") {holder(); translate([40,0,2.3]) screw();}
else assembly(part=="exploded" ? 1 : 0);
