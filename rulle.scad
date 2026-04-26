groove_depth = 3;
groove_width = 3;
ridge_width = 3;

cylinder_diameter = 40;
cylinder_inner_diameter = 25;
cylinder_height = 50;

groove_number = floor(PI * cylinder_diameter / (groove_width + ridge_width));

difference(){
    cylinder(h = cylinder_height, d = cylinder_diameter, $fn = 100);
    
    translate([0, 0, -0.5])
        cylinder(h = cylinder_height + 1, d = cylinder_inner_diameter, $fn = 100);
    
    for (i = [0 : groove_number - 1]){
        rotate([0, 0, i * 360 / groove_number]) {
            translate([cylinder_diameter/2 - groove_depth, -groove_width/2, -0.5]){
                cube([groove_depth + 1, groove_width, cylinder_height + 1]);
            }
        }
    }
}
