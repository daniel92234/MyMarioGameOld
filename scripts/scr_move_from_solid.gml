var collision_right_side = collision_line(bbox_right,bbox_top,bbox_right,bbox_bottom,obj_solid,0,1) != noone
var collision_top_side = collision_line(bbox_left,bbox_top,bbox_right,bbox_top,obj_solid,0,1) != noone
var collision_left_side = collision_line(bbox_left,bbox_top,bbox_left,bbox_bottom,obj_solid,0,1) != noone
var collision_bottom_side = collision_line(bbox_left,bbox_bottom,bbox_right,bbox_bottom,obj_solid,0,1) != noone

var collision_tr_corner = collision_point(bbox_right,bbox_top,obj_solid,0,1) != noone
var collision_tl_corner = collision_point(bbox_left,bbox_top,obj_solid,0,1) != noone
var collision_bl_corner = collision_point(bbox_left,bbox_bottom,obj_solid,0,1) != noone
var collision_br_corner = collision_point(bbox_right,bbox_bottom,obj_solid,0,1) != noone

var collision_inside = collision_rectangle(bbox_left+1,bbox_top+1,bbox_right-1,bbox_bottom-1,obj_solid,0,1) != noone

while place_meeting(x,y,obj_solid)
{
    if collision_tr_corner and collision_br_corner and !(collision_tl_corner or collision_bl_corner)
        x--
    else if (collision_tr_corner or collision_tl_corner) and !(collision_br_corner or collision_bl_corner)
        y++
    else if collision_tl_corner and collision_bl_corner and !(collision_tr_corner or collision_br_corner)
        x++
    else if (collision_br_corner or collision_bl_corner) and !(collision_tr_corner or collision_tl_corner)
        y--
    else if !collision_tr_corner and collision_tl_corner and collision_bl_corner and collision_br_corner
    {
        while collision_point(bbox_right,bbox_bottom,obj_solid,0,1)
            y--
        x++
    }
    else if collision_tr_corner and !collision_tl_corner and collision_bl_corner and collision_br_corner
    {
        while collision_point(bbox_left,bbox_bottom,obj_solid,0,1)
            y--
        x--
    }
    else if collision_tr_corner and collision_tl_corner and !collision_bl_corner and collision_br_corner
    {
        while collision_point(bbox_left,bbox_top,obj_solid,0,1)
            y++
        x--
    }
    else if collision_tr_corner and collision_tl_corner and collision_bl_corner and !collision_br_corner
    {
        while collision_point(bbox_right,bbox_top,obj_solid,0,1)
            y++
        x++
    }
    else if !collision_tr_corner and collision_tl_corner and !collision_bl_corner and collision_br_corner
    {
        while collision_point(bbox_right,bbox_bottom,obj_solid,0,1)
            y--
        x++
    }
    else if collision_tr_corner and !collision_tl_corner and collision_bl_corner and !collision_br_corner
    {
        while collision_point(bbox_left,bbox_bottom,obj_solid,0,1)
            y--
        x--
    }
    else if collision_right_side and !collision_top_side and !collision_left_side and !collision_bottom_side
        x--
    else if !collision_right_side and collision_top_side and !collision_left_side and !collision_bottom_side
        y++
    else if !collision_right_side and !collision_top_side and collision_left_side and !collision_bottom_side
        x++
    else if !collision_right_side and !collision_top_side and !collision_left_side and collision_bottom_side
        y--
    else
        y++
    
}
