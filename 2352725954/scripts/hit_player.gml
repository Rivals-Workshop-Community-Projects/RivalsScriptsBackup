//hit_player - called when one of your hitboxes hits a player

//makes it so chakram cant hit after you hit
if(my_hitboxID.kb_scale > 0 && chak_exists){
    with(pHitBox){
        if(player == other.player && attack == AT_FSPECIAL_AIR && hbox_num == 2){
            hit_priority = 0;
        }
    }
}

if(my_hitboxID.attack == AT_FSPECIAL_3 && my_hitboxID.hbox_num == 2){
    
    var tempx = floor(lerp(my_hitboxID.x, hit_player_obj.x, 0.5));
    var tempy = floor(lerp(my_hitboxID.y, hit_player_obj.y - (hit_player_obj.char_height/2), 0.5));
    
    spawn_hit_fx(tempx, tempy, 301);
}

if(my_hitboxID.attack == AT_USPECIAL_2 && hit_player_obj.state_cat == SC_HITSTUN && !hit_player_obj.clone){
    if(my_hitboxID.hbox_num == 7){
        hit_player_obj.x = lerp(hit_player_obj.x, x + (56 * dcos(uspec2_angle)*spr_dir), 0.6);
        hit_player_obj.y = lerp(hit_player_obj.y, y+20 + (56 * -dsin(uspec2_angle)), 0.6);
    }else if(my_hitboxID.hbox_num < 6){
        hit_player_obj.x = lerp(hit_player_obj.x, x + (56 * dcos(uspec2_angle)*spr_dir), 0.2);
        hit_player_obj.y = lerp(hit_player_obj.y, y+20 + (56 * -dsin(uspec2_angle)), 0.2);
    }
}

if(my_hitboxID.attack == AT_DSPECIAL_1){
    
    sound_play(asset_get("sfx_blow_heavy2"), false, noone, 0.7, 0.95);
}


if(my_hitboxID.attack == AT_DSPECIAL_2 && my_hitboxID.hbox_num == 1){
    
    hit_player_obj.spr_dir *= -1;
    hit_player_obj.hsp = -(hit_player_obj.hsp+3)
    sound_play(sound_get("sfx_cape"), false, noone, 0.8, 1.0);
    sound_play(sound_get("sfx_swordlight"), false, noone, 0.7, 0.95);
}

