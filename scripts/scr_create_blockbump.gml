///scr_create_blockbump

/*
**  Usage:
**      scr_create_blockbump(alarm[0],owner)
**
**  Given:
**      alarm[0]    alarm[0] timer use 1 or 2
**      owner       Who bumped the block?
**
**  Purpose:
**      Creates a block bump for bumping enemies.
*/

mybump = instance_create(x,y-8,obj_blockbump)
with mybump
{
    image_xscale = other.bbox_right-other.bbox_left+1
    myblock_yscale = other.bbox_bottom-other.bbox_top+1
    alarm[0] = argument0
    owner = argument1
    
    //Block bump surround
    mysurround = instance_create(x-1,y,obj_blockbump_surround)
    with mysurround
    {
        image_xscale = other.image_xscale+2
        image_yscale = other.myblock_yscale+9
        mybump = other.id
        owner = argument1
            
    }
        
}
