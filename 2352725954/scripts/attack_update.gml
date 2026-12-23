//B - Reversals
if (attack == AT_FSPECIAL || attack == AT_FSPECIAL_2 || attack == AT_USPECIAL ||  attack == AT_USPECIAL_2 || attack == AT_USPECIAL_3 || attack == AT_DSPECIAL || attack == AT_DSPECIAL_2 || attack == AT_DSPECIAL_3){
    trigger_b_reverse();
}

if(attack == AT_FSTRONG || attack == AT_USTRONG || attack == AT_DSTRONG){
	if(window == 1 && window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH)-1 && strong_charge % 10 == 0){
		spawn_base_dust(x-(20*spr_dir), y, DFX_DASH, spr_dir);
		if(attack != AT_FSTRONG) spawn_base_dust(x+(20*spr_dir), y, DFX_DASH, -spr_dir);
	}
}

switch (attack)
{
    case AT_JAB:
        if(window == 4 && window_timer == 1){
            clear_button_buffer(PC_ATTACK_PRESSED);
        }else if(window == 7 && window_timer == 3){
	    	spawn_base_dust(x+(40*spr_dir), y, DFX_DASH_START, -spr_dir);
	    }
        break;
    
    case AT_DTILT:
	    if(window == 1 && window_timer == 4){
	    	spawn_base_dust(x-(10*spr_dir), y, DFX_DASH_TURN);
	    }
    	break;

    case AT_UAIR:
        if(window == 2 || window == 3) hud_offset = 60;
        break;

    case AT_DAIR:
        if(window == 1 && window_timer == 1){
            reset_attack_value(AT_DAIR, AG_NUM_WINDOWS);
        }
        if(window == 1 && window_timer == 12){
            sound_play(asset_get("sfx_ori_stomp_spin"));
        }
        if(window <= 3 && !free){
            if(window == 2 || (window == 3 && window_timer <= 8)){
                destroy_hitboxes();
                set_attack_value(AT_DAIR, AG_NUM_WINDOWS, 5);
                window = 4;
                window_timer = 0;
                sound_play(asset_get("sfx_zetter_downb"));
                create_hitbox( AT_DAIR, 6, x, y);
                spawn_base_dust(x, y, DFX_LAND);
            }else{
                destroy_hitboxes();
                window_timer = 0;
                window = 6;
                spawn_base_dust(x, y, DFX_LAND);
            }
        }
        //Ledge cancel
        if(window >= 4 && free){
            window = 10;
        }
        break;
    
    case AT_FSTRONG:
	    if(window == 2 && window_timer == 5){
	    	spawn_base_dust(x, y, DFX_DASH_TURN);
	    }
    	break;
    
    case AT_USTRONG:
	    if(window == 2 && window_timer == 1){
	    	spawn_base_dust(x, y, DFX_JUMP);
	    }else if(window == 6 && window_timer == (has_hit? 7: 11)){
	    	spawn_base_dust(x, y, DFX_LAND);
	    }
    	break;
    
    case AT_DSTRONG:
	    if(window == 2 && window_timer == 2){
	    	spawn_base_dust(x-(20*spr_dir), y, DFX_DASH, spr_dir);
	    }else if(window == 4 && window_timer == 3){
	    	spawn_base_dust(x+(20*spr_dir), y, DFX_DASH, -spr_dir);
	    }
    	break;
    
    //NSPECIALS------------------------------------------------------------------------------------------------------------------
    #region Nspecials
    
    //Gale Strike (Tornado)
    case AT_NSPECIAL:
        can_fast_fall = false;
        if(window == 1){
            if(window_timer == 1){
                can_b_reverse = true;
            }else if(window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH) && !free){
            	spawn_base_dust(x, y, DFX_DASH_START);
            }
            if(window_timer <= 5 && can_b_reverse){
                if(dir_held == (spr_dir * -1)){
                    can_b_reverse = false;
                    spr_dir *= -1;
                    hsp *= -1;
                }
            }
        }
        break;
        
    //Shuriken of Light
    case AT_NSPECIAL_2:
        can_fast_fall = false;
        if(window == 1){
            if(window_timer == 1){
                can_b_reverse = true;
            }
            if(window_timer <= 5 && can_b_reverse){
                if(dir_held == (spr_dir * -1)){
                    can_b_reverse = false;
                    spr_dir *= -1;
                    hsp *= -1;
                }
            }
        }
        break;
    
    //Blurring Blade
    case AT_NSPECIAL_AIR:
        if(window == 1){
            if(window_timer == 1){
                can_b_reverse = true;
                bblade_charge = 0;
                reset_hitbox_value(AT_NSPECIAL_3, 6, HG_DAMAGE);
                reset_hitbox_value(AT_NSPECIAL_3, 6, HG_BASE_KNOCKBACK);
                reset_hitbox_value(AT_NSPECIAL_3, 6, HG_KNOCKBACK_SCALING);
                reset_hitbox_value(AT_NSPECIAL_3, 6, HG_BASE_HITPAUSE);
                reset_hitbox_value(AT_NSPECIAL_3, 6, HG_HITPAUSE_SCALING);
            }
            if(window_timer <= 5 && can_b_reverse){
                if(dir_held == (spr_dir * -1)){
                    can_b_reverse = false;
                    spr_dir *= -1;
                    hsp *= -1;
                }
            }
        }
        
        can_fast_fall = false;
        //charge logic
        if(window == 2){
            hsp = clamp(hsp, -3, 3);
            vsp = clamp(vsp, -6, 3);
            bblade_charge++;
            if(bblade_charge % 9 == 0){
            	spawn_base_dust(x-(20*spr_dir), y, DFX_DASH, spr_dir);
            }
            
            if((bblade_charge >= 5 && !special_down) || bblade_charge == 50){
                sound_stop(asset_get("sfx_boss_charge"));
                window_timer = 0;
                window++;
                //charge stats
                var charge_amt = (bblade_charge-5)/45;
                set_hitbox_value(AT_NSPECIAL_3, 6, HG_DAMAGE, 6+floor(7*charge_amt));
                set_hitbox_value(AT_NSPECIAL_3, 6, HG_BASE_KNOCKBACK, 8+(floor(10*charge_amt)/10));
                set_hitbox_value(AT_NSPECIAL_3, 6, HG_KNOCKBACK_SCALING, 0.6+(floor(6*charge_amt)/10));
                set_hitbox_value(AT_NSPECIAL_3, 6, HG_BASE_HITPAUSE, 8+(floor(50*charge_amt)/10));
                set_hitbox_value(AT_NSPECIAL_3, 6, HG_HITPAUSE_SCALING, 0.8+(floor(4*charge_amt)/10));
                
                //turn around when pressing back
                if(right_down - left_down == -spr_dir) spr_dir *= -1;
            }
        }else if(window == 4 || window == 5){
            hsp = clamp(hsp, -0.5, 0.5);
            if(free && nspec_stall && !hitpause && (window_timer-3) % 6 == 0){
                vsp = -1.5;
            }
        }else if(window >= 6){
            hsp = clamp(hsp, -2, 2);
            if(nspec_stall) vsp = clamp(vsp, -6, 3);
            if(window == 6){
                if(!free) hsp = 6*spr_dir;
                if(window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH)){
                	if(free && nspec_stall) vsp = -2;
                	else spawn_base_dust(x-(20*spr_dir), y, DFX_DASH_TURN, spr_dir);
                }
            }
        }
        if(window == 8 && window_timer == 20){
			if(!free) hsp = -7*spr_dir;
			nspec_stall = false;
        }
        
        //sfx.
        if(window == 1 && window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH)){
            sound_play(asset_get("sfx_boss_charge"), false, noone, 1.0, 0.9);
            sound_play(asset_get("sfx_zetter_fireball_fire"), false, noone, 0.5, 0.9);
        //multihit sfx. ow.
        }else if((window == 3 && window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH)) ||
        ((window == 4 || window == 5) && (window_timer+1) % 6 == 0) && !(window == 5 && window_timer > 10) && !hitpause){
            sound_play(asset_get("sfx_swipe_weak2"), false, noone, 1.0, 1.0);
            sound_play(asset_get("sfx_zetter_upb_hit"), false, noone, 0.7, 0.8);
        }else if(window == 6 && window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH) - 5){
            sound_play(asset_get("sfx_zetter_fireball_fire"), false, noone, 1.0, 1.0);
        }
        break;
    
    #endregion
    //FSPECIALS------------------------------------------------------------------------------------------------------------------
    #region Fspecials
    //Airborne Assault
    case AT_FSPECIAL:
    	has_fspec1 = has_hit;
		can_fast_fall = false;
		if(window > 2) can_wall_jump = true;
		if(window == 1){
			vsp = clamp(vsp, -3, 2);
			if(window_timer == 1){
				reset_attack_value(AT_FSPECIAL_1, AG_NUM_WINDOWS);
				set_attack_value(AT_FSPECIAL_1, AG_OFF_LEDGE, 1);
				fspec1_timer = 0;
				sound_play(sound_get("sfx_fspec1charge"), false, noone, 1.0, 1.0);
			}
		}else if(window == 2 && window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH)){
			sound_stop(sound_get("sfx_fspec1charge"));
			hsp = 10*spr_dir;
			vsp = -2;
			if(!free) spawn_base_dust(x-(20*spr_dir), y, DFX_DASH_TURN, spr_dir);
		}else if(window == 3){
			can_move = false;
			vsp = clamp(vsp, -2, 2);
			fspec1_timer++;
			if(fspec1_timer >= 36){
				window_timer = 0;
				window++;
			}
			
			//bounce on hit
			if(has_hit && !hitpause){
				window_timer = 0;
				window = 5;
				set_attack_value(AT_FSPECIAL_1, AG_NUM_WINDOWS, 7);
				destroy_hitboxes();
				create_hitbox(AT_FSPECIAL_1, 2, x, y);
				sound_stop(sound_get("sfx_fspec1spin"));
				sound_play(asset_get("sfx_swipe_heavy2"), false, noone, 1.0, 1.1);
			}/*else if(fspec1_timer > 9 && !has_hit && !hitpause && hsp == 0){
				//end early at ledges
				window_timer = 0;
				window = 4;
				sound_stop(sound_get("sfx_fspec1spin"));
				sound_play(asset_get("sfx_swipe_medium1"), false, noone, 0.8, 1.1);
			}*/
		}else if(window == 4){
			set_attack_value(AT_FSPECIAL_1, AG_OFF_LEDGE, 0);
		}
		break;
    
    //Gale Stab
    case AT_FSPECIAL_2:
        can_fast_fall = false;
        //can_move = window != 2;
        if(window > 2) can_wall_jump = true;
        
        if(window == 1 && window_timer == 1){
            gstab_charge = 0;
            gstab_cancel = false;
            reset_window_value(AT_FSPECIAL_2, 5, AG_WINDOW_TYPE);
            reset_attack_value(AT_FSPECIAL_2, AG_OFF_LEDGE);
            
            reset_window_value(AT_FSPECIAL_2, 4, AG_WINDOW_HSPEED);
            reset_window_value(AT_FSPECIAL_2, 5, AG_WINDOW_CUSTOM_GROUND_FRICTION);
            reset_window_value(AT_FSPECIAL_2, 5, AG_WINDOW_CUSTOM_AIR_FRICTION);
            
            reset_hitbox_value(AT_FSPECIAL_2, 1, HG_DAMAGE);
            reset_hitbox_value(AT_FSPECIAL_2, 1, HG_BASE_KNOCKBACK);
            reset_hitbox_value(AT_FSPECIAL_2, 1, HG_KNOCKBACK_SCALING);
            reset_hitbox_value(AT_FSPECIAL_2, 1, HG_BASE_HITPAUSE);
            reset_hitbox_value(AT_FSPECIAL_2, 1, HG_HITPAUSE_SCALING);
            reset_hitbox_value(AT_FSPECIAL_2, 1, HG_VISUAL_EFFECT);
            reset_hitbox_value(AT_FSPECIAL_2, 1, HG_HIT_SFX);
            
            sound_play(asset_get("sfx_boss_charge"), false, noone, 0.9, 1.3);
            
        }else if(window == 2){
            vsp = clamp(vsp, -6, 4);
            if(get_gameplay_time() % 4 == 0){
                var rand = random_func(0, 32, true);
                spawn_hit_fx(x-((4+rand)*spr_dir), y-10-rand, vfx_gstab_sparkle);
            }
            if(gstab_charge % 9 == 0){
            	spawn_base_dust(x-(20*spr_dir), y, DFX_DASH, spr_dir);
            }
            //charge
            if(gstab_charge == 99){
                sound_play(sound_get("sfx_fspecial2flash"), false, noone, 0.8, 1.0);
                white_flash_timer = 10;
            }
            if(gstab_charge < 100) gstab_charge++;
            if(gstab_charge >= 6 && !special_down){
                sound_stop(asset_get("sfx_boss_charge"));
                window_timer = 0;
                window++;
                //charge stats
                var charge_amt = (gstab_charge-6)/100;
                set_window_value(AT_FSPECIAL_2, 4, AG_WINDOW_HSPEED, 16+floor(8*charge_amt));
                set_window_value(AT_FSPECIAL_2, 5, AG_WINDOW_CUSTOM_GROUND_FRICTION, 0.8+(floor(8*charge_amt)/10));
                set_window_value(AT_FSPECIAL_2, 5, AG_WINDOW_CUSTOM_AIR_FRICTION, 0.4+(floor(6*charge_amt)/10));
                
                set_hitbox_value(AT_FSPECIAL_2, 1, HG_DAMAGE, 7+floor(9*charge_amt));
                set_hitbox_value(AT_FSPECIAL_2, 1, HG_BASE_KNOCKBACK, 7+floor(2*charge_amt));
                set_hitbox_value(AT_FSPECIAL_2, 1, HG_KNOCKBACK_SCALING, 0.6+(floor(6*charge_amt)/10));
                set_hitbox_value(AT_FSPECIAL_2, 1, HG_BASE_HITPAUSE, 7+floor(6*charge_amt));
                set_hitbox_value(AT_FSPECIAL_2, 1, HG_HITPAUSE_SCALING, 0.6+(floor(6*charge_amt)/10));
                if(charge_amt > 0.5){
                    set_hitbox_value(AT_FSPECIAL_2, 1, HG_VISUAL_EFFECT, 304);
                    set_hitbox_value(AT_FSPECIAL_2, 1, HG_HIT_SFX, sound_get("sfx_swordheavy"));
                }
                spawn_base_dust(x-(20*spr_dir), y, DFX_DASH_START, spr_dir);
            }
        }else if(window == 3 && window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH) && free){
            gstab_cancel = 1;
            set_attack_value(AT_FSPECIAL_2, AG_OFF_LEDGE, 1);
            vsp = clamp(vsp, 0, 1.5);
        }
        //cancel logic
        if(window >= 4 && !free && gstab_cancel = 1) gstab_cancel = 2;
        else if(window >= 4 && free && gstab_cancel = 2){
            destroy_hitboxes();
            attack_end();
            window = 10;
        }
        if(window == 5 && window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH) && free){
            set_window_value(AT_FSPECIAL_2, 5, AG_WINDOW_TYPE, 7);
        }
        break;
    
    //Chakram
    case AT_FSPECIAL_AIR:
        can_move = false;
        can_fast_fall = false;
        if(window == 1){
            if(window_timer == 1){
                can_b_reverse = true;
                /*if(dir_counter[0] > 0 || dir_counter[1] > 0){
                    chak_speed = 1;
                }else{
                    chak_speed = 0;
                }*/
                reset_attack_value(AT_FSPECIAL_3, AG_NUM_WINDOWS);
                reset_window_value(AT_FSPECIAL_3, 1, AG_WINDOW_GOTO);
                reset_hitbox_value(AT_FSPECIAL_3, 1, HG_WINDOW);
                reset_hitbox_value(AT_FSPECIAL_3, 1, HG_PROJECTILE_HSPEED);
                reset_hitbox_value(AT_FSPECIAL_3, 1, HG_PROJECTILE_VSPEED);
                reset_hitbox_value(AT_FSPECIAL_3, 2, HG_WINDOW);
                reset_hitbox_value(AT_FSPECIAL_3, 2, HG_PROJECTILE_HSPEED);
                reset_hitbox_value(AT_FSPECIAL_3, 2, HG_PROJECTILE_VSPEED);
            }
            if(window_timer <= 5 && can_b_reverse){
                if(dir_held == (spr_dir * -1)){
                    can_b_reverse = false;
                    spr_dir *= -1;
                    hsp *= -1;
                }
            }
            if(window_timer == 16){
                chak_speed = !special_down;
                //Yes I did in fact pull out my notebook and do some quick trig calculations
                //for these numbers so it'll be almost exactly 20 degrees
                
                //UPDATE: Me from 6 years ago was so smug about not knowing cos() exists.
                if(up_down){
                    set_attack_value(AT_FSPECIAL_3, AG_NUM_WINDOWS, 3);
                    set_window_value(AT_FSPECIAL_3, 1, AG_WINDOW_GOTO, 3);
                    if(chak_speed == 0){
                        set_hitbox_value(AT_FSPECIAL_3, 1, HG_WINDOW, 0);
                        set_hitbox_value(AT_FSPECIAL_3, 2, HG_WINDOW, 3);
                        set_hitbox_value(AT_FSPECIAL_3, 2, HG_PROJECTILE_VSPEED, -1.48);
                        set_hitbox_value(AT_FSPECIAL_3, 2, HG_PROJECTILE_HSPEED, 4);
                    }else{
                        set_hitbox_value(AT_FSPECIAL_3, 2, HG_WINDOW, 0);
                        set_hitbox_value(AT_FSPECIAL_3, 1, HG_WINDOW, 3);
                        set_hitbox_value(AT_FSPECIAL_3, 1, HG_PROJECTILE_VSPEED, -4.45);
                        set_hitbox_value(AT_FSPECIAL_3, 1, HG_PROJECTILE_HSPEED, 12.22);
                    }
                }else if(down_down){
                    set_attack_value(AT_FSPECIAL_3, AG_NUM_WINDOWS, 4);
                    set_window_value(AT_FSPECIAL_3, 1, AG_WINDOW_GOTO, 4);
                    if(chak_speed == 0){
                        set_hitbox_value(AT_FSPECIAL_3, 1, HG_WINDOW, 0);
                        set_hitbox_value(AT_FSPECIAL_3, 2, HG_WINDOW, 4);
                        set_hitbox_value(AT_FSPECIAL_3, 2, HG_PROJECTILE_VSPEED, 1.48);
                        set_hitbox_value(AT_FSPECIAL_3, 2, HG_PROJECTILE_HSPEED, 4);
                    }else{
                        set_hitbox_value(AT_FSPECIAL_3, 1, HG_WINDOW, 4);
                        set_hitbox_value(AT_FSPECIAL_3, 2, HG_WINDOW, 0);
                        set_hitbox_value(AT_FSPECIAL_3, 1, HG_PROJECTILE_VSPEED, 4.45);
                        set_hitbox_value(AT_FSPECIAL_3, 1, HG_PROJECTILE_HSPEED, 12.22);
                    }
                }else{
                    if(chak_speed == 0){
                        set_hitbox_value(AT_FSPECIAL_3, 1, HG_WINDOW, 0);
                        set_hitbox_value(AT_FSPECIAL_3, 2, HG_WINDOW, 2);
                        set_hitbox_value(AT_FSPECIAL_3, 2, HG_PROJECTILE_HSPEED, 4.33);
                    }else{
                        set_hitbox_value(AT_FSPECIAL_3, 1, HG_WINDOW, 2);
                        set_hitbox_value(AT_FSPECIAL_3, 2, HG_WINDOW, 0);
                    }
                }
                
                if(!free) spawn_base_dust(x-(10*spr_dir), y, DFX_DASH_START, spr_dir);
            }
        }
        break;
    #endregion
    //USPECIALS------------------------------------------------------------------------------------------------------------------
    #region Uspecials
    //Stone Scabbard
    case AT_USPECIAL:
        if(window == 1 && window_timer == 1){
            sscab_rehit = false;
            reset_hitbox_value(AT_USPECIAL_1, 4, HG_BASE_KNOCKBACK);
        }else if( window == 1 && window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH) && !free){
			spawn_base_dust(x, y, DFX_JUMP);
        }
        
        can_fast_fall = false;
        if(window > 1) can_wall_jump = true;
        else vsp = clamp(vsp, -6, 0);
        
        if(window == 2 && has_hit_player && !hitpause && !sscab_rehit){
            sscab_rehit = true;
            set_hitbox_value(AT_USPECIAL_1, 4, HG_BASE_KNOCKBACK, 11 - window_timer);
            create_hitbox( AT_USPECIAL_1, 4, x, y);
        }else if(window == 3){
            hsp += (right_down - left_down) * 0.55;
        }else if(window == 4){
            fall_through = down_down;
            if(state_timer >= 70){
                can_jump = true;
                can_shield = true;
            }
            
            if(!free){
                window++;
                window_timer = 0;
                sound_play(sound_get("sfx_uspec1land"));
                destroy_hitboxes();
                create_hitbox( AT_USPECIAL_1, 3, x, y);
                spawn_base_dust(x-(20*spr_dir), y, DFX_DASH_START, spr_dir);
                spawn_base_dust(x+(20*spr_dir), y, DFX_DASH_START, -spr_dir);
            }
        }
        break;
    
    //Skyward Slash Dash
    case AT_USPECIAL_2:
        can_fast_fall = false;
        if(window <= 3) can_move = false;
        if(window > 1) can_wall_jump = true;
        if(window == 1){
            if(window_timer == 1){
                uspec2_angle = 90;
                
                reset_window_value(AT_USPECIAL_2, 2, AG_WINDOW_HSPEED);
                reset_window_value(AT_USPECIAL_2, 2, AG_WINDOW_VSPEED);
                reset_window_value(AT_USPECIAL_2, 3, AG_WINDOW_HSPEED);
                reset_window_value(AT_USPECIAL_2, 3, AG_WINDOW_HSPEED);
                
                reset_hitbox_value(AT_USPECIAL_2, 1, HG_HITBOX_X);
                reset_hitbox_value(AT_USPECIAL_2, 1, HG_HITBOX_Y);
                reset_hitbox_value(AT_USPECIAL_2, 2, HG_HITBOX_X);
                reset_hitbox_value(AT_USPECIAL_2, 2, HG_HITBOX_Y);
                reset_hitbox_value(AT_USPECIAL_2, 3, HG_HITBOX_X);
                reset_hitbox_value(AT_USPECIAL_2, 3, HG_HITBOX_Y);
                reset_hitbox_value(AT_USPECIAL_2, 4, HG_HITBOX_X);
                reset_hitbox_value(AT_USPECIAL_2, 4, HG_HITBOX_Y);
                reset_hitbox_value(AT_USPECIAL_2, 5, HG_HITBOX_X);
                reset_hitbox_value(AT_USPECIAL_2, 5, HG_HITBOX_Y);
                reset_hitbox_value(AT_USPECIAL_2, 6, HG_HITBOX_X);
                reset_hitbox_value(AT_USPECIAL_2, 6, HG_HITBOX_Y);
            }
            hsp = clamp(hsp, -3, 3);
            vsp = clamp(vsp, -5, 0);
            
            if(window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH)){
                //determine angle
                var target_ang = joy_pad_idle? 90 : joy_dir;
                
                //make it so angle cant go downwards if on the ground
                if(!free && target_ang > 180) target_ang = 90 - 90*spr_dir;
                
                //turn around if angling backwards
                if(target_ang > 90 && target_ang < 270 && spr_dir == 1){
				    spr_dir = -1;
				}else if(target_ang < 90 || target_ang > 270 && spr_dir == -1){
				    spr_dir = 1;
				}
				
                if(spr_dir == -1) target_ang = (180 - target_ang); //mirror the angle if facing backwards.
                
                uspec2_angle = target_ang; //set final angle
                
                var u2_speed = 8.5;
                set_window_value(AT_USPECIAL_2, 2, AG_WINDOW_HSPEED, u2_speed * dcos(uspec2_angle));
                set_window_value(AT_USPECIAL_2, 2, AG_WINDOW_VSPEED, u2_speed * -dsin(uspec2_angle));
                set_window_value(AT_USPECIAL_2, 3, AG_WINDOW_HSPEED, u2_speed * dcos(uspec2_angle));
                set_window_value(AT_USPECIAL_2, 3, AG_WINDOW_VSPEED, u2_speed * -dsin(uspec2_angle));
                var h_distance = 56;
                set_hitbox_value(AT_USPECIAL_2, 1, HG_HITBOX_X, h_distance * dcos(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 1, HG_HITBOX_Y, -20 + h_distance * -dsin(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 2, HG_HITBOX_X, h_distance * dcos(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 2, HG_HITBOX_Y, -20 + h_distance * -dsin(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 3, HG_HITBOX_X, h_distance * dcos(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 3, HG_HITBOX_Y, -20 + h_distance * -dsin(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 4, HG_HITBOX_X, h_distance * dcos(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 4, HG_HITBOX_Y, -20 + h_distance * -dsin(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 5, HG_HITBOX_X, h_distance * dcos(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 5, HG_HITBOX_Y, -20 + h_distance * -dsin(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 6, HG_HITBOX_X, h_distance * dcos(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 6, HG_HITBOX_Y, -20 + h_distance * -dsin(uspec2_angle));
                
                var dust = spawn_base_dust(x, y-20, DFX_DOUBLE_JUMP, spr_dir);
                dust.draw_angle = uspec2_angle*spr_dir-(90*spr_dir);
            }
        }else if(window == 2 && window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH)){
            sound_play(sound_get("sfx_swinglight"), false, noone, 1.1, 0.9);
        }else if(window == 3){
            //bonk off the ground
            if(angle_difference(uspec2_angle, 270) <= 45 && !free && !hitpause){
            	var win_tmp = window_timer;
                window = 5;
                window_timer = 20;
                y -= 2;
                vsp = -5;
                hsp = clamp(hsp, -7, 7);
                spawn_hit_fx(x, y, 304);
                sound_play(asset_get("sfx_blow_medium2"), false, noone, 1.0, 0.95);
                if(win_tmp < 15) create_hitbox(AT_USPECIAL_2, 8, floor(x+hsp), floor(y-20));
            }else if(!free && !hitpause){
            	
            	//go straight if slightly angling into the ground
            	uspec2_angle = 0; //set final angle
                
                var u2_speed = 8.5;
                set_window_value(AT_USPECIAL_2, 2, AG_WINDOW_HSPEED, u2_speed * dcos(uspec2_angle));
                set_window_value(AT_USPECIAL_2, 2, AG_WINDOW_VSPEED, u2_speed * -dsin(uspec2_angle));
                set_window_value(AT_USPECIAL_2, 3, AG_WINDOW_HSPEED, u2_speed * dcos(uspec2_angle));
                set_window_value(AT_USPECIAL_2, 3, AG_WINDOW_VSPEED, u2_speed * -dsin(uspec2_angle));
                var h_distance = 56;
                set_hitbox_value(AT_USPECIAL_2, 1, HG_HITBOX_X, h_distance * dcos(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 1, HG_HITBOX_Y, -20 + h_distance * -dsin(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 2, HG_HITBOX_X, h_distance * dcos(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 2, HG_HITBOX_Y, -20 + h_distance * -dsin(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 3, HG_HITBOX_X, h_distance * dcos(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 3, HG_HITBOX_Y, -20 + h_distance * -dsin(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 4, HG_HITBOX_X, h_distance * dcos(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 4, HG_HITBOX_Y, -20 + h_distance * -dsin(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 5, HG_HITBOX_X, h_distance * dcos(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 5, HG_HITBOX_Y, -20 + h_distance * -dsin(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 6, HG_HITBOX_X, h_distance * dcos(uspec2_angle));
                set_hitbox_value(AT_USPECIAL_2, 6, HG_HITBOX_Y, -20 + h_distance * -dsin(uspec2_angle));
            }
            //multihit sfx
            if(window_timer < 15 && (window_timer+1) % 3 == 0 && !hitpause) sound_play(sound_get("sfx_swinglight"), false, noone, 1.1, 0.95+(window_timer*0.01));
        }else if(window == 4){
            if(window_timer == 1){
                vsp *= 0.6;
                hsp *= 0.6;
            }
        }
        break;
    
    //Hero's Spin
    case AT_USPECIAL_GROUND:
        if(window == 1){
            if(window_timer == 1){
                spin_charge = 0;
                reset_hitbox_value(AT_USPECIAL_3, 1, HG_DAMAGE);
                reset_hitbox_value(AT_USPECIAL_3, 1, HG_BASE_KNOCKBACK);
                reset_hitbox_value(AT_USPECIAL_3, 1, HG_KNOCKBACK_SCALING);
                reset_hitbox_value(AT_USPECIAL_3, 2, HG_DAMAGE);
                reset_hitbox_value(AT_USPECIAL_3, 2, HG_BASE_KNOCKBACK);
                reset_hitbox_value(AT_USPECIAL_3, 2, HG_KNOCKBACK_SCALING);
                reset_hitbox_value(AT_USPECIAL_3, 3, HG_DAMAGE);
                reset_hitbox_value(AT_USPECIAL_3, 3, HG_BASE_KNOCKBACK);
                reset_hitbox_value(AT_USPECIAL_3, 3, HG_KNOCKBACK_SCALING);
                reset_attack_value(AT_USPECIAL_3, AG_NUM_WINDOWS);
                if(free){
                    set_attack_value(AT_USPECIAL_3, AG_NUM_WINDOWS, 12);
                    window = 7;
                    window_timer = 0;
                    spincount = 0;
                }
            }
            if(window_timer == 6 && special_down){
                window = 2;
                window_timer = 0;
                sound_play(sound_get("sfx_uspec3charge"));
            }else if(window_timer == 6 && !special_down){
                window = 3;
                window_timer = 0;
            }
        }else if(window == 2){
            if(!special_down || spin_charge >= 50){
                //Charged
                window++;
                window_timer = 0;
                sound_stop(sound_get("sfx_uspec3charge"))
                var charge_amt = 0.02 * spin_charge;
                set_hitbox_value(AT_USPECIAL_3, 1, HG_DAMAGE, 9 + (7 * charge_amt));
                set_hitbox_value(AT_USPECIAL_3, 1, HG_BASE_KNOCKBACK, 8 + (1 * charge_amt));
                set_hitbox_value(AT_USPECIAL_3, 1, HG_KNOCKBACK_SCALING, .9 + (0.30 * charge_amt));
                set_hitbox_value(AT_USPECIAL_3, 2, HG_DAMAGE, 6 + (4 * charge_amt));
                set_hitbox_value(AT_USPECIAL_3, 2, HG_BASE_KNOCKBACK, 5 + (1.5 * charge_amt));
                set_hitbox_value(AT_USPECIAL_3, 2, HG_KNOCKBACK_SCALING, .6 + (0.15 * charge_amt));
                set_hitbox_value(AT_USPECIAL_3, 3, HG_DAMAGE, 6 + (4 * charge_amt));
                set_hitbox_value(AT_USPECIAL_3, 3, HG_BASE_KNOCKBACK, 5 + (1.5 * charge_amt));
                set_hitbox_value(AT_USPECIAL_3, 3, HG_KNOCKBACK_SCALING, .6 + (0.15 * charge_amt));
                
                spawn_base_dust(x-20, y, DFX_DASH_START, 1);
            	spawn_base_dust(x+20, y, DFX_DASH_START, -1);
            }
            
            if(spin_charge % 9 == 0){
            	spawn_base_dust(x-10, y, DFX_DASH, 1);
            	spawn_base_dust(x+10, y, DFX_DASH, -1);
            }
            
            spin_charge++;
            
        }else if(window >= 7){
            can_fast_fall = false;
            can_wall_jump = true;
            if(window == 9 && window_timer == 2){
                if(spincount == 2){
                    window = 10;
                    window_timer = 0;
                }else{
                    spincount++;
                }
            }
        }
        break;
    #endregion
    //DSPECIALS------------------------------------------------------------------------------------------------------------------
    #region Dspecials
    //Blade Counter
    case AT_DSPECIAL:
        can_fast_fall = false;
        move_cooldown[AT_DSPECIAL] = 15;
        if(window == 1 && window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH)){
            spawn_hit_fx(x+(24*spr_dir), y-50-rand, 19);
            super_armor = true;
            
            reset_attack_value(AT_DSPECIAL_1, AG_NUM_WINDOWS);
            reset_hitbox_value(AT_DSPECIAL_1, 1, HG_DAMAGE);
            reset_hitbox_value(AT_DSPECIAL_1, 1, HG_KNOCKBACK_SCALING);
            
        }else if(window == 2){
            can_move = false;
            vsp = clamp(vsp, -3, 3);
            if(window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH)) super_armor = false;
        }else if(window == 4 || window == 5){
            if(window == 4 && window_timer == 12 && !free && !hitpause) hsp = 12*spr_dir;
            else if(window == 4 && window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH)) sound_play(asset_get("sfx_swipe_medium2"), false, noone, 1.0, 0.9);
            hsp = clamp(hsp, -2, 2);
            vsp = clamp(vsp, -1, 0);
        }
        break;
    
    //Reversal Slash
    case AT_DSPECIAL_2:
        can_fast_fall = false;
        if(window == 1 && window_timer == 1){
            rslash_id = noone;
        }
        if(window == 1 && window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH)){
            if(free && dspec_stall){
                dspec_stall = false;
                if(vsp > -2.5) vsp = -2.5;
            }
            rslash_id = create_hitbox( AT_DSPECIAL_2, 2, x, y);
            if(!free) spawn_base_dust(x-(10*spr_dir), y, DFX_DASH_START, spr_dir);
        }
        if(window == 2 && rslash_id != noone && instance_exists(rslash_id) && move_cooldown[AT_DSPECIAL_2] <= 0){
            //Reflect detection. Destroy a projectile, put the reflect on cooldown, and spawn the rainbow wave
            with(pHitBox){
                if(type == 2 && player != other.player && place_meeting(x, y, other.rslash_id)){
                    if(!plasma_safe) destroyed = true;
                    var temp_dmg = damage;
                    with(other){
                        move_cooldown[AT_DSPECIAL_2] = 5;
                        set_hitbox_value(AT_DSPECIAL_2, 3, HG_DAMAGE, 5+temp_dmg);
                        create_hitbox( AT_DSPECIAL_2, 3, x+(21*spr_dir), y-32);
                        sound_play(sound_get("sfx_dspec2reflect"));
                    }
                }
            }
        }
        if(window >= 2) hsp = clamp(hsp, -4, 4)
        break;
    
    //Power Thrust
    case AT_DSPECIAL_AIR:
        can_move = false;
        can_fast_fall = false;
        can_wall_jump = true;
        if(window == 1){
			if(window_timer == 1){
				reset_attack_value(AT_DSPECIAL_3, AG_NUM_WINDOWS);
				if(free){
					set_attack_value(AT_DSPECIAL_3, AG_NUM_WINDOWS, 6);
					window = 4;
					window_timer = 0;
				}
        	}else if(window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH) && !free){
				spawn_base_dust(x, y, DFX_DASH_START, spr_dir);
        	}
        }else if(window == 2){
            set_attack_value(AT_DSPECIAL_3, AG_OFF_LEDGE, (was_parried? false:special_down));
        }else if(window >= 4 && window <= 6 && !free){
            if(window == 5){
                destroy_hitboxes();
                set_attack_value(AT_DSPECIAL_3, AG_NUM_WINDOWS, 8);
                window = 7;
                window_timer = 0;
                sound_play(asset_get("sfx_blow_heavy2"));
            }else{
                set_attack_value(AT_DSPECIAL_3, AG_NUM_WINDOWS, 9);
                destroy_hitboxes();
                window = 9;
                window_timer = 0;
                sound_play(asset_get("sfx_med2"));
            }
        }
        break;
    #endregion
    
    case AT_TAUNT:
        if(practice && !mii_sword_playtest){
        	if(window == 1 && window_timer == 1) dtaunt = down_down;
            if(window == 4 && window_timer == 1 && !dtaunt){
                menu_timer = 126;
            }
            if(menu_open = true){
                window = 4;
                window_timer = 2;
            }
        }
        break;
}

#define spawn_base_dust
///spawn_base_dust(x, y, dust_fx, ?dir)
///Spawns a base game dust effect with its usual parameters.
if (hitpause) return noone; // Dust effects do funky things in hitpause for some reason
var x = argument[0], y = argument[1], dfx = argument[2], dir = argument_count > 3 && argument[3] != 0 ? argument[3] : spr_dir;
var dust = spawn_dust_fx(x, y, asset_get("empty_sprite"), 24);
with (dust) {
    dust_fx = dfx; dust_color = 0; spr_dir = dir;
    switch (dfx) {
        case DFX_LAND: case DFX_LAND_BIG: break;
        case DFX_DOUBLE_JUMP: case DFX_DASH_START: case DFX_DOUBLE_JUMP_SMALL:
            dust_length = 21; break;
        case DFX_DASH: dust_length = 16; break;
        case DFX_WALK: dust_length = 12; break;
        case DFX_TECH: case DFX_TECH_BIG: 
            dust_length = 18; dust_color = 1; break;
        case DFX_HIT_SURFACE: case DFX_HIT_SURFACE_SMALL:    
            dust_length = 10; dust_color = 0; break;
        case DFX_HIT_SURFACE_FG: case DFX_HIT_SURFACE_SMALL_FG: 
            dust_length = 15; dust_color = 1; break;
        case DFX_PARRY: dust_length = 18; dust_color = 1; break;
        case DFX_JUMP: dust_length = 12; break;
        case DFX_SKID: dust_length = 21; break;
        case DFX_DAMAGE_PUFF: case DFX_DAMAGE_PUFF_BIG:
            dust_length = 18; break;
        case DFX_WAVEDASH: dust_fx = DFX_DASH_TURN; dust_color = 1;
        case DFX_DASH_TURN:
            dust_length = 21; break;
        case DFX_FAST_FALL: dust_length = 12; break;
        case DFX_KO_SPARK: dust_length = 30; dust_color = 4; break;
        case DFX_KO_LINES: dust_length = 30; dust_color = 1; break;
        case DFX_KO_SLASH: dust_length = 25; dust_color = 1; break;
        case DFX_KO_STAR:  dust_length = 35; break;
        case DFX_WAVEDASH_INPLACE: dust_fx = DFX_LAND; dust_color = 1; break;
        case DFX_WALLJUMP: dust_fx = DFX_LAND; draw_angle = -90 * dir; break;
    }
}
return dust;
//#region Dust Effect Macros
#macro DFX_LAND 0 
#macro DFX_LAND_BIG 1
#macro DFX_DOUBLE_JUMP 2
#macro DFX_DASH_START 3
#macro DFX_DASH 4
#macro DFX_WALK 5
#macro DFX_TECH 6
#macro DFX_HIT_SURFACE 7 // landing after big hitstun and not bouncing
#macro DFX_HIT_SURFACE_FG 8
#macro DFX_PARRY 9
#macro DFX_PARRY_BG_UNUSED 10 // This one is .. something.
#macro DFX_JUMP 11
#macro DFX_SKID 12 // I don't know when this one is used
#macro DFX_DAMAGE_PUFF 13
#macro DFX_DAMAGE_PUFF_BIG 14 // I don't know when this one is used
#macro DFX_DASH_TURN 15
#macro DFX_DOUBLE_JUMP_SMALL 16
#macro DFX_FAST_FALL 17
#macro DFX_HIT_SURFACE_SMALL 18 // landing after small hitstun and not bouncing
#macro DFX_HIT_SURFACE_SMALL_FG 19
#macro DFX_TECH_BIG 20
#macro DFX_KO_SPARK 21
#macro DFX_KO_LINES 22
#macro DFX_KO_SLASH 23
#macro DFX_KO_STAR 24
// custom stuff for convenience
#macro DFX_WAVEDASH 25 // Dash turn with a different color type
#macro DFX_WAVEDASH_INPLACE 26 // Land with a different color type
#macro DFX_WALLJUMP 27 // Rotated Land
//#endregion