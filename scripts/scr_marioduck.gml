///scr_marioduck()

/*
**  Usage:
**      scr_marioduck()
**
**  Returns:
**      The sprite_index of Mario's ducking sprite based on the current powerup.
*/
switch global.level_powerup
{
    case cs_small: return spr_mario_small_duck
    case cs_big: return spr_mario_big_duck
    case cs_fire: return spr_mario_fire_duck
    case cs_hammer: return spr_mario_hammer_duck
    case cs_leaf: return spr_mario_leaf_duck
    case cs_tanooki: return spr_mario_tanooki_duck
    case cs_super: return spr_mario_super_duck
    case cs_carrot: return spr_mario_carrot_duck
    case cs_bee: return spr_mario_bee_duck
    case cs_propeller: return spr_mario_propeller_duck
    case cs_boomerang: return spr_mario_boomerang_duck
}
