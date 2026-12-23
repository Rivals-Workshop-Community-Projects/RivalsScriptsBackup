//hitbox_update

switch (attack){
    case AT_NSPECIAL:
        if(orig_player == player_id.player){ //rock check
            draw_timer_timer++;
            if(draw_timer_timer >= 4){
                draw_timer_timer = 0;
                draw_timer++;
            }
            if(draw_timer > 4){
                draw_timer = 0;
            }
        }
        break;
        
    case AT_NSPECIAL_2:
        switch (hitbox_timer){
            
            case 4:
                hitstun_factor = 1;
                damage = 2;
                kb_value = 3;
                kb_scale = 0.1;
                hitpause = 3;
                hitpause_growth = 0.1;
                //spawn_hit_fx(x, y, 113);
                break;
            
            case 14:
                hitstun_factor = 1;
                damage = 5;
                kb_value = 5;
                kb_scale = 0.1;
                hitpause = 6;
                hitpause_growth = 0.2;
                sound_effect = sound_get("sfx_swordmedium");
                //spawn_hit_fx(x, y, 113);
                break;
            
            case 24:
                hitstun_factor = 1;
                damage = 7;
                kb_value = 7;
                kb_scale = 0.2;
                hitpause = 9;
                hitpause_growth = 0.3;
                sound_effect = sound_get("sfx_swordheavy");
                //spawn_hit_fx(x, y, 113);
                break;
            
        }
        if(hitbox_timer % 2 == 0){
            spawn_hit_fx(x, y, my_vfx);
        }
        break;
    
    case AT_FSPECIAL_AIR:
        player_id.move_cooldown[player_id.AT_FSPECIAL_3] = 45;
        if(!free || (hbox_num == 2 && hitbox_timer == length-1)){
            destroy_fx = 14;
            destroyed = true;
        }
        if(hbox_num == 2){
            switch (hitbox_timer){
        
                case 16:
                   custom_friction = 0.05;
                   break;
                //case 36:
                //    kb_angle = 130
                //    break;
             
                case 56:
                    custom_friction = 0;
                    break;
                
            }
            if(custom_friction != 0){
                hsp -= (max_hsp * custom_friction);
                vsp -= (max_vsp * custom_friction);
            }
            if(hitbox_timer % 12 == 0 && hit_priority > 0){
                for (var i = 0; i < 20; i++){
                    can_hit[i] = 1;
                }
            }
        }
        break;
    
    case AT_DSPECIAL_2:
        if(hitbox_timer == length-2){
            destroyed = true;
        }
        break;
    
    case AT_TAUNT:
        if(place_meeting(x, y, asset_get("par_block"))){
            destroyed = true;
        }
        if(player_id.state == PS_ATTACK_GROUND && player_id.attack == AT_TAUNT && 
        player_id.window == 2 && player_id.window_timer == 25){
            destroy_fx = 1;
            destroyed = true;
        }
        break;
}