// Edge Pod / Micro-DC (OpenSCAD)
$fn = 48;

module cabinet(w=0.6, d=1.2, h=2.0) { color("#333") cube([w,d,h]); }
module row(n=4, spacing=0.2) { for (i=[0:n-1]) translate([i*(0.6+spacing),0,0]) cabinet(); }
module mini_crac() { color("#3b82f6") cube([0.5,1.0,2.0]); }
module ups() { color("#d97706") cube([0.8,0.8,1.8]); }
module battery() { color("#1f2937") cube([0.8,0.8,1.2]); }
module switch_pair() { color("#22c55e") cube([0.6,0.4,0.2]); }
module mmwave() { color("#0ea5e9") cylinder(h=0.5, r=0.15); }

module pod() {
  // Pod container
  color("#e5e7eb") cube([5,3,2.5]);
  // Racks
  translate([0.5,0.5,0]) row(4);
  // Cooling & power
  translate([4.2,0.5,0]) mini_crac();
  translate([4.2,1.7,0]) ups();
  translate([4.2,2.6,0]) battery();
  // Network
  translate([2.2,2.6,2.1]) switch_pair();
  // 5G/mmWave antenna mast
  translate([4.8,0.2,2.5]) mmwave();
}

pod();
