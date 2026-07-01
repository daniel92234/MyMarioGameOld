///outside_view()

/*
**  Usage:
**      outside_view()
**
**  Returns:
**      Whether or not the object is outside the active region
*/

if instance_exists(obj_levelmanager)
    return bbox_right < view_xview[0]-obj_levelmanager.active_bound_left or
    bbox_left > view_xview[0]+view_wview[0]+obj_levelmanager.active_bound_right or
    bbox_bottom < view_yview[0]-obj_levelmanager.active_bound_top or
    bbox_top > view_yview[0]+view_hview[0]+obj_levelmanager.active_bound_bottom
else
    return noone
