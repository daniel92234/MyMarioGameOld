///outside_view_active()

/*
**  Usage:
**      outside_view_active()
**
**  Returns:
**      Whether or not the object is outside a region within the active region
**
**  Purpose:
**      For objects that can do events when going outside of view before deactivating
**      outside of view.
*/

if instance_exists(obj_levelmanager)
    return bbox_right < view_xview[0]-obj_levelmanager.active_bound_left+1 or
    bbox_left > view_xview[0]+view_wview[0]+obj_levelmanager.active_bound_right-1 or
    bbox_bottom < view_yview[0]-obj_levelmanager.active_bound_top+1 or
    bbox_top > view_yview[0]+view_hview[0]+obj_levelmanager.active_bound_bottom-1
else
    return noone
