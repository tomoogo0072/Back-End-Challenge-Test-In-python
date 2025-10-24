// Advanced Multi-Type Data Center Campus (OpenSCAD)
// Scale: 1 unit = 1 meter (approx)

$fn = 48;

// --- Helpers ---
module rounded_box(size=[10,10,3], r=0.5) {
  minkowski() { cube(size - [2*r,2*r,0], center=false); cylinder(r=r, h=size[2]); }
}

module rack(w=0.6, d=1.2, h=2.2) {
  color("#333") cube([w,d,h]);
}

module hot_cold_row(racks=10, spacing=0.2) {
  // Alternate cold aisle front, hot aisle back
  for (i=[0:racks-1]) translate([i*(0.6+spacing),0,0]) rack();
}

module containment_row(racks=10) {
  // Add containment top
  hot_cold_row(racks);
  color("#88c") translate([0,-0.05,2.2]) cube([racks*(0.8),1.3,0.3]);
}

module inrow_cooling(len=6) {
  color("#4aa3df") cube([0.3, len, 2.0]);
}

module liquid_cooling_unit() {
  color("#2dd4bf") rounded_box([1.0,1.0,2.2], 0.1);
}

module cage(area=[8,8,2.5]) {
  color("#999", 0.5) translate([0,0,0]) cube(area, center=false);
}

module power_room() { color("#d97706") rounded_box([8,4,3],0.2); }
module cooling_plant() { color("#3b82f6") rounded_box([10,6,3],0.2); }
module soc_noc() { color("#64748b") rounded_box([8,5,3],0.2); }
module storage_vault() { color("#7e22ce") rounded_box([6,6,3],0.2); }

// --- Zones ---
module zone1_bigdata() {
  // 4 rows of high-density racks with liquid cooling
  translate([2,2,0]) containment_row(12);
  translate([2,5,0]) containment_row(12);
  translate([2,8,0]) containment_row(12);
  translate([2,11,0]) containment_row(12);
  // Liquid cooling manifolds
  translate([1.2,2,0]) liquid_cooling_unit();
  translate([1.2,8,0]) liquid_cooling_unit();
}

module zone2_compute() {
  translate([2,16,0]) hot_cold_row(10);
  translate([2,18.5,0]) hot_cold_row(10);
}

module zone3_storage() {
  // Denser, deeper racks
  for (i=[0:7]) translate([2+i*(0.8),22,0]) rack(0.7,1.4,2.2);
}

module zone4_network() {
  // Network core blocks
  color("#22c55e") translate([2,25,0]) rounded_box([4,2,2.5],0.1);
  color("#22c55e") translate([7,25,0]) rounded_box([4,2,2.5],0.1);
}

// --- Buildings ---
module enterprise_building() {
  // White space hall
  color("#e5e7eb") rounded_box([20,28,3],0.25);
  zone1_bigdata();
  zone2_compute();
  zone3_storage();
  zone4_network();
  // In-row cooling along aisles
  translate([0.5,2,0]) inrow_cooling(26);
}

module support_building() {
  translate([24,0,0]) power_room();
  translate([24,5,0]) cooling_plant();
  translate([24,12,0]) soc_noc();
  translate([24,18,0]) storage_vault();
}

module renewable_assets() {
  // Rooftop solar on enterprise building
  color("#0ea5e9") translate([0.5,0.5,3.05]) cube([19,27,0.05]);
  // Battery storage cube
  color("#1f2937") translate([23,25,0]) rounded_box([4,3,2.5],0.1);
}

module campus() {
  enterprise_building();
  support_building();
  renewable_assets();
}

// Render
translate([0,0,0]) campus();
