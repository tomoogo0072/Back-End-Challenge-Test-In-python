// Advanced Multi-Type Data Center 3D Model (OpenSCAD)
// Units: millimeters; Scale: 1mm = 0.2m (adjust as needed)

/*
Zones:
- Zone 1: High-Density Big Data (liquid cooled)
- Zone 2: Standard Compute (air cooled)
- Zone 3: Storage
- Zone 4: Network Core
Support:
- Security/Mantrap, SOC/NOC, Power/Cooling, Edge Pods, Network Hub, Vault
Features:
- Hot/cold aisle containment, liquid manifolds, solar/BESS blocks
*/

// -------- Parameters --------
scale_factor = 1; // global scale
site_len = 1500 * scale_factor; // mm
site_wid = 900 * scale_factor;  // mm
floor_height = 80 * scale_factor;

rack_w = 6 * scale_factor;   // 600mm
rack_d = 10 * scale_factor;  // 1000mm
rack_h = 42 * scale_factor;  // 42U

// Aisle geometry
cold_aisle_w = 12 * scale_factor; // 1.2m
hot_aisle_w  = 10 * scale_factor; // 1.0m
row_gap      = 8 * scale_factor;  // service gap

// Colors
c_zone1 = [0.60, 0.80, 1.00];
c_zone2 = [0.80, 0.88, 1.00];
c_zone3 = [0.88, 0.85, 1.00];
c_zone4 = [0.82, 1.00, 0.90];
c_support = [0.95, 0.95, 0.95];
c_power = [1.00, 0.82, 0.82];
c_glass = [0.50, 0.75, 1.00, 0.2];

// -------- Helpers --------
module box(l, w, h, col=[0.9,0.9,0.9], r=0) {
  color(col) cube([l, w, h]);
}

module rack() {
  color([0.1,0.1,0.1]) cube([rack_w, rack_d, rack_h]);
}

module cold_aisle(l) {
  color([0.85,0.93,1.0,0.6]) cube([l, cold_aisle_w, 1]);
}

module hot_aisle(l) {
  color([1.0,0.88,0.85,0.6]) cube([l, hot_aisle_w, 1]);
}

module liquid_manifold(l) {
  color([0.0,0.7,0.55]) cube([l, 1.5, 1.5]);
}

module zone_outline(l, w, h=1, col=[1,1,1]) {
  color(col) translate([0,0,0]) cube([l,w,h]);
}

// Place a row: rack, aisle pattern (cold-hot-cold ...)
module contained_row(num_racks, row_len) {
  // racks spaced along length
  spacing = (row_len - (num_racks*rack_w)) / (num_racks+1);
  for(i=[0:num_racks-1]) {
    translate([spacing + i*(rack_w+spacing), 0, 0]) rack();
  }
}

// -------- Layout Coordinates (approximate to 2D plan) --------
// Origin at site southwest corner

module zone1_hd() {
  // Zone 1 rectangle
  zone_l = 700; zone_w = 260; // mm
  translate([380, 120, 0]) {
    box(zone_l, zone_w, 1, c_zone1);
    // Rows: 5 rack rows with alternating aisles
    row_len = zone_l - 40;
    translate([20, 30, 0]) contained_row(20, row_len);
    translate([20, 30 + rack_d + cold_aisle_w, 0]) contained_row(20, row_len);
    translate([20, 30 + 2*(rack_d + cold_aisle_w) + hot_aisle_w, 0]) contained_row(20, row_len);
    // Aisles
    translate([20, 30 + rack_d, 0]) cold_aisle(row_len);
    translate([20, 30 + rack_d + cold_aisle_w, 0]) hot_aisle(row_len);
    translate([20, 30 + 2*(rack_d + cold_aisle_w), 0]) cold_aisle(row_len);
    // Manifold
    translate([20, zone_w-10, 1]) liquid_manifold(row_len);
  }
}

module zone2_std() {
  zone_l = 700; zone_w = 200;
  translate([380, 420, 0]) {
    box(zone_l, zone_w, 1, c_zone2);
    row_len = zone_l - 40;
    translate([20, 25, 0]) contained_row(18, row_len);
    translate([20, 25 + rack_d + cold_aisle_w, 0]) contained_row(18, row_len);
    translate([20, 25 + 2*(rack_d + cold_aisle_w), 0]) hot_aisle(row_len);
  }
}

module zone3_storage() {
  zone_l = 420; zone_w = 220;
  translate([380, 650, 0]) {
    box(zone_l, zone_w, 1, c_zone3);
    for(x=[20:60:zone_l-40]) for(y=[20:60:zone_w-40])
      translate([x,y,0]) rack();
  }
}

module zone4_network() {
  zone_l = 220; zone_w = 220;
  translate([820, 650, 0]) {
    box(zone_l, zone_w, 1, c_zone4);
    // core blocks
    color([0.2,0.6,0.4]) translate([20,20,0]) cube([60,60,20]);
    color([0.2,0.6,0.4]) translate([100,20,0]) cube([60,60,20]);
    color([0.2,0.6,0.4]) translate([20,100,0]) cube([60,60,20]);
    color([0.2,0.6,0.4]) translate([100,100,0]) cube([60,60,20]);
  }
}

module support_spaces() {
  // Security/Mantrap
  translate([60, 170, 0]) box(280, 210, 1, c_support);
  // SOC/NOC
  translate([60, 410, 0]) box(280, 180, 1, c_support);
  // Power/Cooling plant
  translate([60, 610, 0]) box(280, 250, 1, c_power);
}

module right_column() {
  // Edge pods & hub
  translate([1100, 120, 0]) box(360, 340, 1, [0.9,1,0.97]);
  // Storage vault
  translate([1100, 480, 0]) box(360, 160, 1, [1,0.97,0.9]);
  // Energy & sensors
  translate([1100, 660, 0]) box(360, 160, 1, [0.92,0.97,1]);
}

module facade() {
  // smart glass walls
  translate([50, 50, 40]) color(c_glass) cube([1400, 820, 2]);
}

// -------- Assembly --------
module site() {
  // base slab
  color([0.98,0.99,1.0]) cube([1500, 900, 2]);
  zone1_hd();
  zone2_std();
  zone3_storage();
  zone4_network();
  support_spaces();
  right_column();
  facade();
}

// Render
site();
