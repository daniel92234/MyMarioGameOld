///General platform script

//If Mario is on this moving platform
if instance_exists(obj_mario)
{

    if collision_rectangle(bbox_left,bbox_top-5,bbox_right,bbox_top+4,obj_mario,0,0)
    and obj_mario.y < y-26
    and obj_mario.state < 2
    {
    
        //Check if moving through a solidtop from below
        var check = collision_rectangle(obj_mario.bbox_left,bbox_top-5,obj_mario.bbox_right,bbox_top+1,obj_solidtop,0,1)
    
        //If there is no ceiling above Mario while moving up
        if not (vspeed < 0 and collision_rectangle(obj_mario.bbox_left,obj_mario.bbox_top,obj_mario.bbox_right,obj_mario.bbox_top,obj_solid,0,0))
        {
        
            //Snap Mario vertically
            if (not check) or (check.bbox_top-5 < bbox_top and vspeed < 0)
                obj_mario.y = ceil(bbox_top-32)
    
        }
        else
        {
            //If this platform is solid, damage Mario by squishing him against the ceiling
            if object_is_ancestor(object_index,obj_solid) or object_index = obj_solid
            {
                if global.level_powerup != cs_small and global.level_powerup != cs_big
                    global.level_powerup = cs_big
                with obj_mario event_user(7)
            }
            
            //Else make Mario phase through the solidtop
            else
            {
                obj_mario.y += 5
                obj_mario.vspeed += 1
            }
            
        }
        
        //Move Mario horizontally if there is no solid in his way
        if instance_exists(obj_mario)
            if (hspeed > 0 and not collision_rectangle(obj_mario.bbox_right+hspeed,obj_mario.bbox_top,obj_mario.bbox_right+hspeed,obj_mario.bbox_bottom-1,obj_solid,0,0))
            or (hspeed < 0 and not collision_rectangle(obj_mario.bbox_left+hspeed,obj_mario.bbox_top,obj_mario.bbox_left+hspeed,obj_mario.bbox_bottom-1,obj_solid,0,0))
                obj_mario.x += hspeed
    
    }
    
}

//Collision list
var collision_list = collision_rectangle_list(bbox_left,bbox_top-5,bbox_right,bbox_top+4,obj_physicsparent,0,0)

//If other objects are on the platform
if collision_list != noone
    for (var i = 0; i < ds_list_size(collision_list); i++)
    {
        instance_collision = ds_list_find_value(collision_list,i)
        if instance_collision.physics = 1 and instance_collision.y < y-(instance_collision.bbox_bottom-instance_collision.bbox_top-5) and (instance_collision.vspeed > vspeed or (vspeed >= 0 and instance_collision.vspeed >= 0))
        {
        
            //Check if moving through a solidtop from below
            var check = collision_rectangle(instance_collision.bbox_left,bbox_top-5,instance_collision.bbox_right,bbox_top+1,obj_solidtop,0,1)
            
            if not (vspeed < 0 and collision_rectangle(instance_collision.bbox_left,instance_collision.bbox_top,instance_collision.bbox_right,instance_collision.bbox_top,obj_solid,0,0))
            {
                //Snap instance vertically
                if (not check and bbox_top+4 > instance_collision.bbox_bottom) or (check and check.bbox_top-5 < bbox_top and vspeed < 0)
                {
                    instance_collision.y = ceil(bbox_top-(instance_collision.bbox_bottom-instance_collision.bbox_top+1)-(instance_collision.bbox_top-instance_collision.y))
                    instance_collision.vspeed = 0
                }

            }
            else
            {
                if !(object_is_ancestor(object_index,obj_solid) or object_index = obj_solid)
                {
                    instance_collision.y += 5
                    instance_collision.vspeed += 1
                }
                
            }
            
            //Move instance horizontally if there is no solid in the way
            if (hspeed > 0 and not collision_rectangle(instance_collision.bbox_right+hspeed,instance_collision.bbox_top,instance_collision.bbox_right+hspeed,instance_collision.bbox_bottom-1,obj_solid,0,0))
            or (hspeed < 0 and not collision_rectangle(instance_collision.bbox_left+hspeed,instance_collision.bbox_top,instance_collision.bbox_left+hspeed,instance_collision.bbox_bottom-1,obj_solid,0,0))
                instance_collision.x += hspeed
            
        }
        
    }
