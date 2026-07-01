/// collision_rectangle_list_object

/*  
**  Usage:
**      collision_rectangle_list(x1,y1,x2,y2,obj,prec,notme)
**
**  Given:
**      x1,y1       First corner of the collision rectangle (filled), real
**      x2,y2       Opposite corner of the collision rectangle (filled), real
**      obj         Object to check for collision (or all), real
**      prec        True for precise collision checking, bool
**      notme       True to ignore the calling instance, bool
**
**  Purpose:
**      Returns a list data structure populated with unique object indexs of instances 
**      colliding with a given rectangle, or noone if no instances found.
**      Useful for returning a list children objects for checking.
*/

// GMLscripts.com/license

var x1,y1,x2,y2,obj,prec,notme,dsid,i
x1 = argument0
y1 = argument1
x2 = argument2
y2 = argument3
obj = argument4
prec = argument5
notme = argument6
dsid = ds_list_create()

with obj
    if !notme or id != other.id
    {
        i = collision_rectangle(x1,y1,x2,y2,id,prec,0)
        if i != noone
            if !ds_list_find_index(dsid,i.object_index)
                ds_list_add(dsid,i.object_index)
        
    }

//If the list is empty, deallocate the list and return noone
if ds_list_empty(dsid)
{
    ds_list_destroy(dsid)
    return noone
}

//Return the collision list
else
    return dsid
