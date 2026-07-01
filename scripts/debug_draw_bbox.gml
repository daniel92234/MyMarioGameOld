///debug_draw_bbox(color)

/*
**  Usage:
**      debug_draw_bbox(color)
**
**  Given:
**      color      Outline color
**
*/
draw_set_color(argument0)
draw_rectangle(bbox_left,bbox_top,bbox_right,bbox_bottom,1)
draw_set_color(c_white)
