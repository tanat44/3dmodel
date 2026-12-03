$fn=64;

module round_rect(width, height, thickness, radius){
    linear_extrude(thickness)
    offset(r = radius)
    square([width - 2 * radius, height - 2 * radius], center = true);
}

module round_rect_chamfer(width, height, thickness, radius, chamfer){
    dz = 0.01;
    union(){
        round_rect(width=width, height, thickness=thickness-abs(chamfer), radius);
        hull(){
            translate([0,0,thickness-abs(chamfer)])round_rect(width=width, height, thickness=thickness-abs(chamfer), radius);
            
            translate([0,0,thickness-dz])
            round_rect(width=width-chamfer*2, height = height-chamfer*2, thickness=dz, radius);
        }
    }
}

round_rect_chamfer(30,10,2,2,-1);