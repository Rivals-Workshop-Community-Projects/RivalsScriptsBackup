//got_hit - called when you're hit by a hitbox

char_height = 62; //what

if(menu_timer > -1){
    menu_timer = -1;
}
move_cooldown[AT_USPECIAL] = 0;
dspec_stall = true;
nspec_stall = true;
has_fspec1 = true;

//Blade Counter
if(attack == AT_DSPECIAL_1 && super_armor && (state == PS_ATTACK_AIR || state == PS_ATTACK_GROUND)){
    window_timer = 0;
    window = 4;
    set_attack_value(AT_DSPECIAL_1, AG_NUM_WINDOWS, 6);
    take_damage( player, hit_player_obj.player, -enemy_hitboxID.damage );
    
    //attack scaling
    var hb_strength = floor((enemy_hitboxID.damage + (enemy_hitboxID.kb_value/3) + (enemy_hitboxID.kb_scale*5))/2);
    
    set_hitbox_value(AT_DSPECIAL_1, 1, HG_DAMAGE, ceil(enemy_hitboxID.damage*1.3) );
    set_hitbox_value(AT_DSPECIAL_1, 1, HG_KNOCKBACK_SCALING, 0.4 + hb_strength/10);
    
    if(enemy_hitboxID.type == 1){
        hitstop = enemy_hitboxID.hitpause+5;
        hit_player_obj.hitstop = enemy_hitboxID.hitpause+20;
    }
    spr_dir = sign(hit_player_obj.x - x);
	
	super_armor = false;
}