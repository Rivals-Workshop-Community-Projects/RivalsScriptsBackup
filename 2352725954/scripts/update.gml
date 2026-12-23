//update
if(joy_pad_idle == false){
    if(joy_dir <= 60 || joy_dir >= 300){
        dir_held = 1;
    }else if(joy_dir >= 120 && joy_dir <= 240){
        dir_held = -1;
    }else{
        dir_held = 0;
    }
}else{
    dir_held = 0;
}

//testing vs attacks
/*with(oPlayer){
	if(state == PS_IDLE && self != other){
		set_attack(AT_FSTRONG);
		//state_timer = 4;
		//state_timer--;
	}
}//*/

//I realize this code is horribly inefficient but hard_pressed doesn't work on keyboard.
/*if(right_pressed){
    dir_counter[1] = 7;
}else if(left_pressed){
    dir_counter[0] = 7;
}

if (dir_counter[1] > 0){
    dir_counter[1]--;
}
if (dir_counter[0] > 0){
    dir_counter[0]--;
}*/

if (!free || state == PS_WALL_JUMP){
    move_cooldown[AT_USPECIAL] = 0;
    dspec_stall = true;
    nspec_stall = true;
    has_fspec1 = true;
}

if(!has_fspec1) move_cooldown[AT_FSPECIAL_1] = 2;

if(attack == AT_UAIR && state = PS_LANDING_LAG && char_height > 62){
    char_height -= 4;
}

chak_exists = false;
with(pHitBox){
    if(player == other.player && attack == AT_FSPECIAL_AIR && hbox_num == 2){
        other.chak_exists = true;
    }
}

//failsafe to remove counter armor
if(attack == AT_DSPECIAL_1 && super_armor && state != PS_ATTACK_AIR && state != PS_ATTACK_GROUND){
	super_armor = false;
}

//special menu timer
if(menu_timer >= 0){
    menu_open = true;
    if(!practice){
        can_move = false;
        can_attack = false;
        can_jump = false;
        can_strong = false;
        can_ustrong = false;
        can_special = false;
        can_shield = false;
        can_fast_fall = false;
        hsp = 0;
        vsp = 0;
        if(attack != AT_TAUNT){
            state = PS_SPAWN;
        }
    }
    if(menu_timer > 120 || menu_timer <= 20){
        menu_timer--;
    }
}else{
    menu_open = false;
}

if(close_timer >= 0){
    close_timer--;
}

//menu selection
if(menu_open){
    menu_close = true;
    if(up_down){
        menu_dir = 0;
    }else if(down_down){
        menu_dir = 2;
    }else if(dir_held == 1){
        menu_dir = 1;
    }else{
        menu_dir = -1;
    }
    if(menu_timer == 125){
        sound_play(asset_get("mfx_forward"));
    }
    if(active_col < 4){
        if(menu_dir != -1 && menu_dir != prev_dir){
            specialnums[active_col] = menu_dir;
            sound_play(asset_get("mfx_change_color"));
            for(var i = 0; i < 3; i++){
                if(i != menu_dir){
                    specs_chosen[active_col, i] = false;;
                }
            }
            active_col++;
        }
        prev_dir = menu_dir;
    }
    if(active_col >= 4 && menu_confirm){
        menu_timer = 20;
        menu_confirm = false;
        
        //set synced number to our chunk
        synced_number = generate_specials_chunk(specialnums);
        
        set_synced_var(player, synced_number);
    }
}

//resets menu variables when closed
if(menu_close && !menu_open){
    if(!practice){
        can_move = true;
        can_attack = true;
        can_jump = true;
        can_strong = true;
        can_ustrong = true;
        can_special = true;
        can_shield = true;
        can_fast_fall = true;
        if(state == PS_SPAWN && get_gameplay_time() >= 120){
            state = PS_IDLE;
        }
    }
    menu_close = false; 
    sound_play(asset_get("mfx_back"));
    close_timer = 4;
    menu_dir = -1;
    prev_dir = -1;
    active_col = 0;
    menu_confirm = true;
    for(var i = 0; i <= 3; i++){
        for(var j = 0; j <= 2; j++){
            specs_chosen[i, j] = true;
        }
    }
}

//vfx stuff
with hit_fx_obj if player_id == other {
	if hit_fx == 303{
        spr_dir = 1;
	}else if hit_fx == other.vfx_gstab_sparkle{
		depth = -6;
	}
}
#define generate_specials_chunk(spec_arr)
//generates the special chunk for synced var, code by supersonic

// chunk format:
// 2 bits per special, dd uu ff nn
// 8 bits total length
var chunk = 0;
//set specials from array, doing it backwards tho. i read it right to left in init
var len = array_length(spec_arr)-1
for (var i = len; i >= 0; i--) {
    //print(`${i} = ${spec_arr[i]}`); //debug print woo
    if (i != len)
        chunk = chunk << 2; //bitshift left 2 to make room for the next value
    chunk += (spec_arr[i] + 1); //add the special's value
}

return chunk;