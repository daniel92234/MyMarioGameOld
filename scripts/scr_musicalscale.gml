///scr_musicalscale(killer,enemy,playsound,considerelite)

/*
**  Usage:
**      scr_musicalscale(killer,enemy,playsound,considerelite)
**
**  Given:
**      killer      Object that is doing the killing
**      enemy       The enemy getting killed
**      playsound   Whether sounds will play
**      considerelite   Whether the hit will consider elite enemies
**
**  Purpose:
**      Creates the appropriate amount of points based on the variable hitpoint.
*/

// For non-scoring enemies
if argument1.elite = -1
{
    if argument2 audio_play_sound(snd_kick0,0,0)
    exit
}

if obj_levelmanager.allow_scoring
    var scoreobject = instance_create(round((argument1.bbox_left+argument1.bbox_right)/2-8),round(argument1.y),obj_score)

if instance_exists(obj_levelmanager)
    switch argument0.hitpoint
    {
        case 0:
            if argument2 audio_play_sound(snd_kick1,0,0)
            if obj_levelmanager.allow_scoring
            {
            
                //200 Points, for non-elite enemies
                if not argument1.elite or not argument3
                    with scoreobject event_user(1)
                            
                //1000 Points, for elite enemies
                else if argument1.elite and argument3
                    with scoreobject event_user(4)
                    
            }
        break
        
        case 1:
            if argument2 audio_play_sound(snd_kick2,0,0)
            if obj_levelmanager.allow_scoring
            {
            
                //400 Points, for non-elite enemies
                if not argument1.elite or not argument3
                    with scoreobject event_user(2)
                            
                //2000 Points, for elite enemies
                else if argument1.elite and argument3
                    with scoreobject event_user(5)
                    
            }
        break
        
        case 2:
            if argument2 audio_play_sound(snd_kick3,0,0)
            if obj_levelmanager.allow_scoring
            {
            
                //800 Points, for non-elite enemies
                if not argument1.elite or not argument3
                    with scoreobject event_user(3)
                            
                //4000 Points, for elite enemies
                else if argument1.elite and argument3
                    with scoreobject event_user(6)
                    
            }
        break
        
        case 3:
            if argument2 audio_play_sound(snd_kick4,0,0)
            if obj_levelmanager.allow_scoring
            {
            
                //1000 Points, for non-elite enemies
                if not argument1.elite or not argument3
                    with scoreobject event_user(4)
                            
                //8000 Points, for elite enemies
                else if argument1.elite and argument3
                    with scoreobject event_user(7)
                    
            }
        break
        
        case 4:
            if argument2 audio_play_sound(snd_kick5,0,0)
            if obj_levelmanager.allow_scoring
            {
            
                //2000 Points, for non-elite enemies
                if not argument1.elite or not argument3
                    with scoreobject event_user(5)
                            
                //1up, for elite enemies
                else if argument1.elite and argument3
                    with scoreobject event_user(8)
                    
            }
        break
        
        case 5:
            if argument2 audio_play_sound(snd_kick6,0,0)
            if obj_levelmanager.allow_scoring
            {
            
                //4000 Points, for non-elite enemies
                if not argument1.elite or not argument3
                    with scoreobject event_user(6)
                            
                //1up, for elite enemies
                else if argument1.elite and argument3
                    with scoreobject event_user(8)
                    
            }
        break
        
        case 6:
            if argument2 audio_play_sound(snd_kick7,0,0)
            if obj_levelmanager.allow_scoring
            {
            
                //8000 Points, for non-elite enemies
                if not argument1.elite or not argument3
                    with scoreobject event_user(7)
                            
                //1up, for elite enemies
                else if argument1.elite and argument3
                    with scoreobject event_user(8)
                    
            }
        break
        
        default:
            if argument2 audio_play_sound(snd_kick8,0,0)
            if obj_levelmanager.allow_scoring
            {
            
                //1up, for non-elite enemies
                if not argument1.elite or not argument3
                    with scoreobject event_user(8)
                            
                //2up Points, for elite enemies
                else if argument1.elite and argument3
                    with scoreobject event_user(9)
                    
            }
        break
    }

argument0.hitpoint++
