// Check if the ai is fighting or running
if (get_training_cpu_action() == CPU_FIGHT && ai_target != self) {
	if (ai_target.initial_invince > 0 && temp_level >= 5) {
		var ai_fighting = false;
		var ai_running = true;
	} else {
		var ai_fighting = true;
		var ai_running = false;
	}
} else {
	var ai_running = false;
	var ai_fighting = false;
}

// Check if the ai is in a attack state
var ai_atk_state = (state == PS_ATTACK_AIR || state == PS_ATTACK_GROUND);

// Check if the target is in a attack state
var targ_atk_state = (ai_target.state == PS_ATTACK_AIR || ai_target.state == PS_ATTACK_GROUND);

// Check if the ai is facing its target
var ai_facing = (spr_dir == 1 && x < ai_target.x) || (spr_dir == -1 && x > ai_target.x);

// Check if target is in an disvantage
var targ_disadv = (ai_target.state == PS_PRATLAND || ai_target.state == PS_PRATFALL ||
		   ai_target.state_cat == SC_HITSTUN || ai_target.was_parried);

// Space saving position checks
var x_sp = x + ((hsp) * 2); var y_sp = y + (round(vsp) * 2);
var targ_x_sp = ai_target.x + ((ai_target.hsp) * 2);
var targ_y_sp = ai_target.y + (round(ai_target.vsp) * 2);

// Get distance from target's point
var targ_dist = point_distance(x_sp, y_sp, targ_x_sp, targ_y_sp);

// Get distances from target's bounding box
if ("hurtboxID" in ai_target && instance_exists(ai_target.hurtboxID)) {
	var targ_hurtid = ai_target.hurtboxID; } else { var targ_hurtid = ai_target;
}
if (x < targ_hurtid.bbox_left) {
	var ai_xdist = abs(targ_hurtid.bbox_left - x);
} else if (x > targ_hurtid.bbox_right) {
	var ai_xdist = abs(targ_hurtid.bbox_right - x);
} else {
	var ai_xdist = 0;
}
var ai_ydist = ai_target.y - y; // Negative = Targ Above; Positive = Targ Below

// Get Stage Information
var left_bz = get_stage_data(SD_LEFT_BLASTZONE_X); var right_bz = get_stage_data(SD_RIGHT_BLASTZONE_X);
var top_bz = get_stage_data(SD_TOP_BLASTZONE_Y); var bottom_bz = get_stage_data(SD_BOTTOM_BLASTZONE_Y);

var side_bz_dist = min(abs(x - left_bz), abs(x - right_bz));
var stage_center = room_width / 2;

// Does the stage, by a slim chance, contain zero solid blocks?
if (check_obj == noone) {
	check_obj = (collision_rectangle(left_bz, top_bz, right_bz, bottom_bz, asset_get("solid_32_obj"), false, true) != noone) ?
		     asset_get("solid_32_obj") : asset_get("jumpthrough_32_obj");
}

// Getting Edges via player positions (as long as they can't go through the floor of some reason)
var p1_x = stage_center; var p2_x = p1_x; var p3_x = p2_x; var p4_x = p3_x;
with (oPlayer) {
	if (collision_rectangle(x, y, x, bottom_bz, other.check_obj, false, true) != noone &&
	    mask_index != asset_get("empty_sprite") && get_gameplay_time() >= 2) {
		if (player == 1) {
			p1_x = x;
		}
		if (player == 2) {
			p2_x = x;
		}
		if (player == 3) {
			p3_x = x;
		}
		if (player == 4) {
			p4_x = x;
		}
	}
}
stage_left = min(p1_x, p2_x, p3_x, p4_x, stage_left);
stage_right = max(p1_x, p2_x, p3_x, p4_x, stage_right);

// If the stage is just jumpthroughs, get the lowest jumpthrough.
if (check_obj == asset_get("jumpthrough_32_obj") &&
    collision_rectangle(left_bz, top_bz, right_bz, stage_top - 2, check_obj, false, true) == noone) {
	stage_top = max(stage_top - 16, top_bz);
}

// Get the distance from the edges
if (x < stage_center) {
	var edge_dist = stage_left - x;
} else {
	var edge_dist = x - stage_right;
}

// Check if target is offstage
if (ai_target != self) {
	with (ai_target) {
		if (x > other.stage_right || x < other.stage_left) &&
		   (collision_rectangle(bbox_left, y, bbox_right, bottom_bz, asset_get("par_block"), false, true) == noone) &&
		   (collision_rectangle(bbox_left, y, bbox_right, bottom_bz, asset_get("par_jumpthrough"), false, true) == noone) {
			var target_offstage = true;
		} else {
			var target_offstage = false;
		}
	}
} else {
	var target_offstage = false;
}

// Determine Edgeguarding
var ai_edgeguarding = (ai_fighting && temp_level > 3 && target_offstage && abs(edge_dist) <= 64 &&
		       !block_check(ai_xdist, 0, 0, 1500, "both", "targ_to") &&
		       block_check(-10, 10, 0, 1500, "both", "x"));

// Keep the ai from holding buttons when they're not supposed to
attack_down = false; strong_down = false; special_down = false;
shield_down = false; taunt_pressed = false; taunt_down = false;

// To make changing them easier and error detection obvious! 8>
far_down_attacks = [0]; far_side_attacks = [0]; mid_side_attacks = [0];
close_up_attacks = [0]; close_down_attacks = [0]; neutral_attacks = [0];

//-------------------------------------------------------------------------
// Toxic code
if (ai_target.state != PS_DEAD && ai_target.state != PS_RESPAWN && ai_target != self) {
	ai_taunt = 0;
} else if (!get_match_setting(SET_PRACTICE)) {
	if (ai_taunt == 0) {
		ai_taunt = 1;
	}
	if (!free) {
		if (ai_taunt == 1) {
			ai_taunt = 2 + random_func(0, 3, true);
		} else if (ai_taunt == 2) {
			taunt_pressed = true;
			if (attack == AT_TAUNT) {
				ai_taunt = -1;
			}
		} else if (ai_taunt == 3) {
			right_down = (spr_dir == 1);
			left_down = (spr_dir == -1);
			taunt_pressed = true;
			if (attack == AT_TAUNT_2) {
				ai_taunt = -1;
			}
		} else if (ai_taunt == 4) {
			left_down = true;
			right_down = true;
		}
	}
}

if (ai_running) { // Run from respawning targets
	if (!ai_recovering) {
		cancel_actions(0); ai_hold_dir("N"); jump_down = true;
		if (!free) {
			ai_commit_dir = 0;
		}
		
		// Running Away
		if (block_check(224, 52, 2, 3000, "both", "targ_aw") && side_bz_dist > 270) { // Run from target
			if ((ai_target.x > x && ai_commit_dir != 1) || ai_commit_dir == -1) {
				left_down = true;
				left_hard_pressed = true;
			} else {
				right_down = true;
				right_hard_pressed = true;
			}
			
			// Ground and Aerial actions
			if (!free) {
				// Roll or jump if target is at least as fast as me
				if (state == PS_JUMPSQUAT) {
					ai_commit_dir = sign(x - ai_target.x);
				} else if (abs(ai_target.hsp) >= abs(hsp) && ai_target.spr_dir == spr_dir &&
					   ai_target.hsp != 0 && targ_dist <= 120) {
					if (random_func(9, 2, true) == 0 || targ_atk_state || state == PS_PARRY_START) {
						left_down = (ai_target.x < x);
						right_down = (ai_target.x >= x);
						shield_pressed = true;
					} else {
						jump_pressed = true;
					}
				}
				// Drop through platforms
				if (!free && !freemd && ai_xdist < 220 && ai_ydist <= 0 &&
				    block_check(-64, 64, 36, 3200, "both", "x") &&
				    (random_func(13, 212 - (12 * temp_level), true) <= 3 || targ_dist <= 96)) {
					down_down = true;
					down_hard_pressed = true;
				}
			} else {
				// Airdodge away
				if (vsp <= 2 && vsp >= -2 && has_airdodge && targ_dist <= 200 &&
				    random_func(20, 28 - (temp_level * 2), true) == 0) {
					if (ai_dodge_dir == -1) {
						ai_hold_dir("TARG");
						ai_dodge_dir = (joy_dir < 180) ? joy_dir + 180 : joy_dir - 180;
					}
					shield_pressed = true;
				}
				// Double Jump
				if (vsp >= -2 && !fast_falling && djumps < max_djumps && ai_ydist >= 0 &&
				    random_func(15, 28 - (2 * temp_level), true) == 0) {
					jump_pressed = true;
				}
				// Fast Fall to run sooner
				var targ_below = (ai_xdist <= 130 && ai_ydist > 0);
				if (vsp >= 1 && !fast_falling && can_fast_fall &&
				    !targ_below && ai_wall_pass <= 0 &&
				    random_func(10, 13 - temp_level, true) == 0) {
					down_down = true;
					down_hard_pressed = true;
				}
			}
			if (ai_wall_pass == 1 && ai_target.x < x) ||
			   (ai_wall_pass == 2 && ai_target.x > x) {
				ai_wall_pass = -1;
			}
		} else if (targ_dist <= 180) { // If cornered, do something else
			if (!free && state_cat == SC_GROUND_NEUTRAL) {
				var evade_act = random_func(22, 2, true);
				if (evade_act == 0) { // Roll to the other side
					right_down = (x < stage_center);
					left_down = (x >= stage_center);
					shield_pressed = true;
				} else if (evade_act == 1) { // Jump over target
					jump_pressed = true;
				}
			}
			if (jump_pressed || free) { // Part of the jumping process
				right_down = (x < stage_center);
				left_down = (x >= stage_center);
			}
			if (free) { // Force the ai to go in a specific direction
				ai_commit_dir = (x < stage_center) ? 1 : -1;
			}
		} else {
			left_down = (spr_dir == 1 && !ai_facing);
			right_down = (spr_dir == -1 && !ai_facing);
		}
		// Airdodge direction control
		if (prev_state == PS_AIR_DODGE) {
			ai_dodge_dir = -1;
		} else if (state == PS_AIR_DODGE && ai_dodge_dir > -1) {
			joy_pad_idle = false;
			joy_dir = ai_dodge_dir;
		}
	}
} else if (ai_fighting) { // AI Fight Improvement Code
	// Increase aggression if ai level is 9 & opponent is in hitstun or close
	if (temp_level == 9 && (targ_disadv || targ_dist < 100)) {
		ai_attack_time = 0;
	}
	
	// Keep the ai from randomly not looking at their target
	if (temp_level >= 6 && (state_cat == SC_GROUND_NEUTRAL || ai_going_into_attack)) {
		if (!ai_facing) {
			ai_hold_dir("B");
		}
		if (x > ai_target.x) {
			right_pressed = false; right_down = false;
		} else if (x < ai_target.x) {
			left_pressed = false; left_down = false;
		}
	}
	
	// Don't be defensive when target is at a disatvantage
	if (temp_level >= 7 && !ai_recovering && targ_disadv) {
		shield_pressed = false;
	}
	
	// Drop through platforms if the target is under you (ai does not do this if the target is still close)
	if (temp_level >= 4 && ground_type == 2 && ai_xdist <= 128 && ai_ydist > 32) {
		cancel_actions(1);
		if (state_cat == SC_GROUND_NEUTRAL || state == PS_DASH ||
		     state == PS_DASH_START || state == PS_DASH_STOP) {
			down_hard_pressed = true;
		}
	}
	
	// Chase far away targets
	if (temp_level >= 8 && ai_xdist > 90 && !ai_going_into_attack && !ai_edgeguarding && !ai_recovering &&
	    (state_cat == SC_GROUND_NEUTRAL || state_cat == SC_AIR_NEUTRAL ||
	     state == PS_DASH || state == PS_DASH_START)) {
		// Not using the ai_hold_dir function cause that cancels every other directions
		left_pressed = false; left_down = false;
		right_pressed = false; right_down = false;
		left_down = (ai_target.x < x);
		right_down = (ai_target.x > x);
		if (state != PS_DASH && state != PS_DASH_START) {
			left_hard_pressed = left_down;
			right_hard_pressed = right_down;
		}
	}
	
	// On walk-off stages, stay away from the side blastzones
	if (!ai_recovering && temp_level >= 5) {
		if (side_bz_dist <= 200 && !ai_atk_state) {
			if (x < stage_center) {
				ai_hold_dir("R", true);
			} else {
				ai_hold_dir("L", true);
			}
		}
	}
	
	// Get ai to jump a bit more when target is close
	if (temp_level > 1 && targ_dist < 125 &&
	    !free && can_attack && can_jump &&
	    random_func(5, 164 - (16 * temp_level), true) == 0) {
		jump_pressed = true;
	}
	
	// Go into strong attack after succussfully parrying
	if (ai_target.was_parried && targ_dist <= 64 && !free && temp_level >= 6 &&
	    (state == PS_PARRY || prev_state == PS_PARRY) && get_player_damage(ai_target.player) >= 70) {
		ai_going_into_attack = false;
		cancel_actions(0);
		if (!ai_facing) {
			ai_hold_dir("B");
		}
		var counter_rng = random_func(1, (ai_xdist <= 24) ? 3 : 2, true);
		left_strong_pressed = (ai_target.x < x && counter_rng == 0);
		right_strong_pressed = (ai_target.x >= x && counter_rng == 0);
		down_strong_pressed = (counter_rng == 1);
		up_strong_pressed = (counter_rng == 2);
	}
	
	// Avoid getting trapped under your own barrel
	if ((!ai_atk_state || can_shield) &&
	    temp_level > 5 && instance_exists(my_barrel)) {
		if (my_barrel.state == 1 && my_barrel.free) {
			if (place_meeting(x + (20 * spr_dir), y - 180, my_barrel) && y > my_barrel.y) {
				if (my_barrel.x < x) {
					ai_hold_dir("R");
				} else {
					ai_hold_dir("L");
				}
				shield_pressed = true;
			}
		}
	}
	
	// Edgeguard
	if (ai_edgeguarding) {
		// Waiting
		if (ai_xdist > 128 && !ai_atk_state) {
			cancel_actions(0);
			if (!free) {
				if (!ai_facing) {
					ai_hold_dir("B");
				} else {
					ai_hold_dir("N");
				}
			} else {
				ai_hold_dir("N");
				right_down = (hsp < -1);
				left_down = (hsp > 1);
				if (ai_xdist > 128 && !fast_falling) {
					down_down = true;
					down_hard_pressed = true;
				}
			}
		}
		
		// Doing stuff
		if (!free) {
			if (ai_xdist <= 224 && ai_ydist < -160) {
				jump_pressed = true;
				jump_down = true;
			} else if (targ_dist > 128 && targ_dist <= 192 &&
				   ai_target.state_cat != SC_HITSTUN &&
				   random_func(7, 62 - (6 * temp_level), true) == 0) {
				var my_attack = (ai_ydist >= -64) ? random_func(10, 2, true) : 2;
				if (my_attack == 0) {
					right_strong_pressed = (ai_target.x > x);
					left_strong_pressed = (ai_target.x < x);
				} else if (my_attack == 1) {
					down_strong_pressed = true;
				} else if (my_attack == 2) {
					up_strong_pressed = true;
				}
			}
		} else if (ai_xdist <= 128 && ai_target.state_cat != SC_HITSTUN) ||
			  (ai_xdist <= 160 && sign(ai_target.hsp) == sign(x - ai_target.x)) {
			jump_pressed = (ai_ydist < -32 && vsp >= 0 && djumps < max_djumps);
			jump_down = true;
			shield_pressed = false;
		}
		
		// Camp with NSpecial & Fspecial
		if (ai_facing && !ai_recovering && ai_xdist > 128 &&
		    random_func(7, 74 - (7 * temp_level), true) == 0) {
			if (move_cooldown[AT_FSPECIAL] == 0) {
				ai_hold_dir("F");
				special_pressed = true;
			} else if (ai_xdist <= 224) {
				ai_hold_dir("N");
				special_pressed = true;
			}
		}
	}
	
	// Attack Knowledge
	if (ai_atk_state) { switch (attack) {
		case AT_JAB:
			if (temp_level > 1) && ((has_hit && !was_parried) || temp_level < 6) {
				ai_hold_dir("N");
				if (random_func(2, 7, true) == 0 || temp_level >= 5) &&
				   (window < get_attack_value(attack, AG_NUM_WINDOWS)) {
					attack_pressed = true;
				}
				if (get_window_value(attack, window - 1, AG_WINDOW_CANCEL_TYPE) == 1) {
					has_hit = false;
				}
			}
		break;
		case AT_DATTACK:
			if (window == 3) {
				if (temp_level >= 5) {
					if (ai_facing && targ_dist <= 58) {
						ai_hold_dir("N", false);
						attack_pressed = true;
					} else if (ai_ydist < -100) {
						jump_pressed = true;
					} else if (ai_ydist >= 80) {
						var pick_attack = random_func(0, 3, true);
						if (ai_facing) {
							ai_hold_dir("F");
						} else {
							ai_hold_dir("B");
						}
						if (pick_attack = 1) {
							up_down = true;
							down_down = false;
						} else {
							up_down = false;
							down_down = true;
						} 
						attack_pressed = true;
					}
				} else {
					var random_flick = random_func(2, 55 - (5 * temp_level), true);
					if (random_flick == 0) {
						ai_hold_dir("N");
						attack_pressed = true;
					}
				}
			}
		break;
		case AT_DAIR:
			if (window == 3) {
				var bottom_bz = get_stage_data(SD_BOTTOM_BLASTZONE_Y);
				shield_pressed = false;
				if (ai_recovering && has_airdodge &&
				   (!has_hit_player || y < bottom_bz - 150)) {
					shield_pressed = true;
				} else if (ai_ydist < -25 && temp_level > 4) {
					if (ai_ydist < -40) {
						ai_hold_dir("U");
					} else if (ai_xdist > 21 && ai_facing) {
						ai_hold_dir("F");
					} else if (ai_xdist > 32 && !ai_facing) {
						ai_hold_dir("B");
					} else {
						ai_hold_dir("N");
					}
					attack_pressed = true;
				}
			}
		break;
		case AT_FSTRONG:
		case AT_USTRONG:
		case AT_DSTRONG:
			if (window == get_attack_value(attack, AG_STRONG_CHARGE_WINDOW) && temp_level > 2) {
				if (ai_facing && !projectile_react(10) && targ_dist <= 240) {
					if (strong_charge == 0 && random_func(0, 2, true) != 0) ||
					   (strong_charge > 0 && random_func(10, 40, true) != 0) ||
					   (ai_edgeguarding && (ai_ydist > 96 + ai_target.vsp || attack == AT_USTRONG)) {
						strong_down = (targ_dist > 100 || get_targ_invince() || temp_level <= 5);
					}
				}
			}
		break;
		case AT_NSPECIAL:
			if (window <= 2) {
				if (temp_level > 1) {
					var random_throw = random_func(8, 5, true);
					switch (random_throw) {
						case 0:
							ai_hold_dir("N");
							break;
						case 1:
							ai_hold_dir("F");
							break;
						case 2:
							ai_hold_dir("B");
							break;
						case 3:
							ai_hold_dir("U");
							break;
						case 4:
							ai_hold_dir("D");
							break;
					}
				} else if (temp_level >= 5) {
					if (ai_ydist <= -100 && ai_xdist <= 120) {
						ai_hold_dir("U", false);
					} else if (ai_xdist <= 100) {
						if (ai_ydist < -60) {
							ai_hold_dir("B");
						} else {
							ai_hold_dir("D");
						}
					} else if (ai_xdist <= 210) {
						ai_hold_dir("N");
					} else {
						ai_hold_dir("F");
					}
					if (random_func(13, 19, true) > 2 && targ_dist > 100 &&
					    !projectile_react(16)) {
						special_down = true;
					}
				}
			}
		break;
		case AT_FSPECIAL:
			if (window == 1 && instance_exists(my_barrel)) {
				if (temp_level >= 5) {
					if (my_barrel.x > ai_target.x) {
						ai_hold_dir("L");
					} else {
						ai_hold_dir("R");
					}
					var tb_dist = abs(ai_target.x - my_barrel.x);
					if (right_down) {
						var targ_speed = min(round(ai_target.hsp), 0);
					} else {
						var targ_speed = max(round(ai_target.hsp), 0);
					}
					if (abs(tb_dist) > 60 + (abs(targ_speed) * 22)) {
						special_down = true;
						if (ai_xdist < 96 || projectile_react(15) || ai_recovering) {
							shield_pressed = true;
						}
					}
				} else if (temp_level > 1 && random_func(3, 30, true) > 0 && ai_xdist > 70) {
					if (spr_dir == -1) {
						ai_hold_dir("L");
					} else {
						ai_hold_dir("R");
					}
					special_down = true;
					if (projectile_react(15) || ai_recovering ||
					    random_func(6, 40, true) == 0) {
						shield_pressed = true;
					}
				}
			}
		break;
	}}
	
	// If you're attacking or in pratfall, don't fall off the stage!
	if (((state == PS_ATTACK_AIR && can_move) || state == PS_PRATFALL) && vsp >= 5 && !ai_recovering) {
		var r_hsp = round(abs(hsp) * 8);
		if (hsp > 0 && !block_check(96 + r_hsp, r_hsp, 0, 3200, "both", "right")) {
			ai_hold_dir("L");
		} else if (hsp < 0 && !block_check(96 + r_hsp, r_hsp, 0, 3200, "both", "left")) {
			ai_hold_dir("R");
		}
	}
	
	// If possible & safe, be defensive while recovering
	if (ai_recovering && temp_level > 3 && !ai_atk_state) {
		var grav_mod = round(gravity_speed * 10);
		if (edge_dist > 0 && targ_dist <= 110 && vsp < (-grav_mod) && has_walljump &&
		    y < bottom_bz - 320 && random_func(3, 39 - (temp_level * 4), true) == 0) {
			var defend_atk = random_func(7, 2, true); // Use neutral air or not
			if (can_attack) {
				if (defend_atk == 1) {
					ai_hold_dir("TARG");
				}
				attack_pressed = true;
			}
		}
	}
		
	// Don't attack target if they're hit be a fatal attack
	if (ai_target.state_cat == SC_HITSTUN && "should_make_shockwave" in ai_target &&
	    ai_target.should_make_shockwave && !ai_atk_state && temp_level >= 7) {
		if (!ai_recovering) {
			cancel_actions(1);
		} else {
			attack_pressed = false;
		}
	}
	
	// Move around solid platforms to reach target
	if ((!ai_recovering || ai_v_reach_dir > 0) && !target_offstage && temp_level >= 5 &&
	    state != PS_RESPAWN && state != PS_DEAD && state_cat != SC_HITSTUN) {
		var solids = asset_get("par_block");
		
		var the_l = min(x, ai_target.x);
		var the_r = max(x, ai_target.x);
		var the_u = min(y - 2, ai_target.y - 2);
		var the_d = max(y - 2, ai_target.y - 2);
		
		var vert_check_me = (collision_rectangle(bbox_left, the_u, bbox_right, the_d, solids, false, true) != noone);
		var vert_check_them = (collision_rectangle(ai_target.bbox_left, the_u, ai_target.bbox_right, the_d, solids, false, true) != noone);
		
		// Found Blocks
		if (vert_check_me && vert_check_them) {
			cancel_actions(0);
			if (ai_h_reach_dir == 0 && !free) {
				// Get the edges of the solid platform your on
				var bottom_bz = get_stage_data(SD_BOTTOM_BLASTZONE_Y);
				for (var i = y; i <= bottom_bz; i++) {
					if (block_check(0, -32, 0, abs(y - i), "solid")) {
						for (var e = x; e >= left_bz; e--) { // Left Side
							if (!place_meeting(e, i + 8, asset_get("par_block")) &&
							    !place_meeting(e, i + 8, asset_get("par_jumpthrough"))) {
								ai_block_lx = e;
								break;
							}
						}
						for (var e = x; e <= right_bz; e++) { // Right Side
							if (!place_meeting(e, i + 8, asset_get("par_block")) &&
							    !place_meeting(e, i + 8, asset_get("par_jumpthrough"))) {
								ai_block_rx = e;
								break;
							}
						}
						
						break;
					}
				}
				
				// Get the direction you should be going in
				var horz_rng = random_func(17, 2, true) * 2;
				if (ai_block_lx > left_bz + 160 && abs(ai_block_lx - x) <= 192) ||
				   (ai_target.x < ai_block_lx) {
					ai_h_reach_dir = -1;
				} else if (ai_block_rx < right_bz - 160 && abs(ai_block_rx - x) <= 192) ||
				   (ai_target.x > ai_block_rx) {
					ai_h_reach_dir = 1;
				} else {
					ai_h_reach_dir = -1 + horz_rng;
				}
				ai_v_reach_dir = sign(ai_ydist);
			} else if (abs(ai_h_reach_dir) == 1) { // Dashing
				if (ai_h_reach_dir == 1) {
					ai_hold_dir("R", true);
				} else {
					ai_hold_dir("L", true);
				}
			}
		} else {
			ai_h_reach_dir = 0;
		}
		
		if (ai_v_reach_dir != 0) { // Vertical Direction Actions
			if (ai_v_reach_dir == 1) {
				cancel_actions(2); special_pressed = false;
				if (ai_ydist <= 48) {
					shield_pressed = true;
				}
				if (!free && !freemd) {
					ai_hold_dir("D", true);
				}
			} else if (!block_check(48, 16, (y - ai_target.y) * -1, -2, "solid") || free) {
				jump_pressed = ((!free || vsp >= 0) && djumps < max_djumps);
				jump_down = true;
				shield_pressed = false;
			}
			// Disable Vertical Direction Reach
			if ((ai_ydist >= 0 && ai_v_reach_dir == -1) ||
			    (ai_ydist <= 32 && ai_v_reach_dir == 1)) && (ai_xdist <= 96 ||
			     !block_check(128, 0, bbox_top - bbox_bottom, -2, "solid", "targ_to")) {
				if (ai_v_reach_dir != 1 || !ai_recovering) {
					ai_v_reach_dir = 0;
				} else if (vsp >= 0) {
					jump_pressed = true;
				}
			}
		}
	} else {
		ai_h_reach_dir = 0;
	}
	
	// STOP WAVEDASHING AFTER I FORCE DROP YOU FROM THE PLATFORM!!!
	if (ai_no_wave > 0) {
		ai_no_wave--; shield_pressed = false;
	}
	
	// If you are back on stage yet target is far behind you
	if (ai_recover_end != 0 && sign(ai_target.x - x) != ai_recover_end && ai_xdist > 96) {
		if (ai_recover_end == 1) {
			ai_hold_dir("DR");
		} else {
			ai_hold_dir("DL");
		}
		if (!free || state_cat == SC_HITSTUN) {
			ai_recover_end = 0;
		}
	}
} else {
	ai_h_reach_dir = 0;
	ai_v_reach_dir = 0;
	ai_recover_end = 0;
}

// Check if there are solids blocking your path
if (ai_fighting || ai_running) {
	if (ai_wall_pass < 1) {
		if (free && ai_wall_pass == 0) || (ai_atk_state) ||
		   (ai_recovering) || (temp_level <= 4) {
			ai_wall_pass = -1; // -1 means, "Don't bother with check"
		} else if (!free) {
			ai_wall_pass = 0; // 0 means, "Can bother with check"
		}
		if (ai_wall_pass == 0) {
			if (block_check(160, 0, -48, -2, "solid", "left", true) && left_down) {
				ai_wall_pass = 1; // Going around wall on left
			} else if (block_check(160, 0, -48, -2, "solid", "right", true) && right_down) {
				ai_wall_pass = 2; // Going around wall on right
			}
		}
	} else { // If solids are found, jump over them
		jump_pressed = ((!free || vsp >= 0) && djumps < max_djumps);
		jump_down = true;
		if (ai_wall_pass == 1) {
			ai_hold_dir("L");
		} else {
			ai_hold_dir("R");
		}
		if (!block_check(192, 48, -34, -2, "solid", "targ_to", true)) ||
		   (ai_v_reach_dir == 0 && ((ai_target.x > x && ai_wall_pass == 1) ||
		    (ai_target.x < x && ai_wall_pass == 2))) ||
		   (!free && state == PS_LAND) || (ai_atk_state) {
			ai_wall_pass = -1;
		}
	}
}

// Pratfall Intel
if (state == PS_PRATFALL) {
	// Avoid target and death pits
	if (!ai_recovering && ai_fighting && temp_level >= 7) {
		if (!block_check(hsp * 2, hsp * 2, 0, 1500, "both", "hurtbox") && hsp != 0) {
			ai_commit_dir = sign(hsp) * -1;
		} else if (ai_xdist <= 160 && !targ_disadv) {
			ai_commit_dir = sign(x - ai_target.x);
		}
		if (ai_commit_dir == 1) {
			ai_hold_dir("R");
		} else if (ai_commit_dir == -1) {
			ai_hold_dir("L");
		}
	}
	// Fastfall
	if (!fast_falling && can_fast_fall && temp_level >= 5) {
		var hsp_dir = (sign(hsp) == -1) ? "left" : "right";
		if (block_check(6 + hsp, 6 - hsp, 0, 1500, "both", "hurtbox") &&
		    !block_check(hsp * 2, 0, -64, 20, "solid", hsp_dir, true)) {
			down_down = true;
			down_hard_pressed = true;
		}
	}
}

// When recovering, get the x positions of each ledge
if (ai_recovering && !block_check(0, -32, 0, 1500, "both") && !ai_ledge_checked) {
	// Get the block distances
	ai_l_ledge = left_bz;
	ai_r_ledge = right_bz;
	for (var i = x - 48; i >= left_bz; i -= 16) {
		if (collision_rectangle(i, y, i + 8, bottom_bz, asset_get("solid_32_obj"), false, true) != noone) {
			ai_l_ledge = i;
			break;
		}
	}
	for (var i = x + 48; i <= right_bz; i += 16) {
		if (collision_rectangle(i - 8, y, i, bottom_bz, asset_get("solid_32_obj"), false, true) != noone) {
			ai_r_ledge = i;
			break;
		}
	}
	ai_ledge_checked = true;
}
if (!ai_recovering) {
	ai_ledge_checked = false; ai_recover_dir = 0;
}

// Better Recovery
if (ai_recovering) {
	// Get the direction you're supposed to go in
	if (edge_dist > 0) {
		ai_recover_dir = sign(stage_center - x);
	} else if (ai_recover_dir == 0) {
		var l_ed = abs(ai_l_ledge - x);
		var r_ed = abs(ai_r_ledge - x);
		var targs_edge = (ai_target.x >= x) ? ai_r_ledge : ai_l_ledge;
		if (ai_l_ledge <= left_bz + 96 || (r_ed <= l_ed && ai_r_ledge < right_bz - 96)) {
			ai_recover_dir = sign(ai_r_ledge - x);
		} else {
			ai_recover_dir = sign(ai_l_ledge - x);
		}
		// Move towards target if you can
		if (ai_fighting && ((prev_state != PS_HITSTUN && prev_state != PS_TUMBLE) ||
		    targs_edge <= 224)) {
			ai_recover_dir = sign(ai_target.x - x);
		}
		ai_recover_end = ai_recover_dir;
	}
	
	// Get the top of the ledge you're aiming for
	var le_x = (ai_recover_dir == 1) ? ai_r_ledge : ai_l_ledge;
	var le_dist = abs(le_x - x); var chk_dir = (ai_recover_dir == -1) ? 2 : 3;
	if (check_obj == asset_get("solid_32_obj") && ai_recover_dir != 0) {
		if (y <= stage_top) { // Above stage_top
			if (collision_rectangle(le_x, y - 1, le_x, stage_top - 1, check_obj, false, true) != noone) {
				stage_top -= 16; // Position up
			} else if (collision_rectangle(le_x, stage_top, le_x, stage_top, check_obj, false, true) == noone &&
				   collision_rectangle(le_x, stage_top, le_x, bottom_bz, check_obj, false, true) != noone) {
				stage_top += 16; // Position down
			}
		} else { // Below stage_top
			if (!block_check(le_dist, 0, -32, 0, "solid", chk_dir) && block_check(le_dist, 0, 0, 1000, "both", chk_dir)) {
				stage_top = 16 * ceil(y / 16); // If blocks aren't detected, snap to player y
			} else { // Otherwise, position yourself as usual
				if (collision_rectangle(le_x, stage_top - 1, le_x, stage_top - 1, check_obj, false, true) != noone) {
					stage_top -= 16;
				} else if (collision_rectangle(le_x, stage_top, le_x, stage_top, check_obj, false, true) == noone &&
					   collision_rectangle(le_x, stage_top, le_x, bottom_bz, check_obj, false, true) != noone) {
					stage_top += 16;
				}
			}
		}
	}
	
	// Force Jumps
	if (place_meeting(x + (5 * ai_recover_dir), y, asset_get("par_block")) &&
	    vsp >= 0 && can_wall_jump && has_walljump) ||
	   (vsp >= 6 && djumps < max_djumps && !jump_pressed && ai_v_reach_dir == 0 &&
	    !special_pressed && !shield_pressed && y >= stage_top - 48) {
		jump_pressed = true;
	}
	
	// Better sense of direction
	if (ai_recover_dir == 1 && ai_v_reach_dir == -1) ||
	   (ai_recover_dir == -1 && ai_v_reach_dir != -1) {
		var us_dir = "left";
		ai_hold_dir("UL");
	} else {
		var us_dir = "right";
		ai_hold_dir("UR");
	}
	if (ai_v_reach_dir == -1 && edge_dist >= 50) {
		ai_v_reach_dir = 0;
	}
	
	// Stay away from the bottom of the stage when recovering
	var top_dist = abs(stage_top - y) * -1;
	var under_stage = (y > stage_top && !block_check(le_dist, 0, 0, 1000, "both", us_dir) &&
			   block_check(-64, 64, top_dist - 64, -32, "solid", "x"));
	if (under_stage) {
		if (edge_dist > 16 && block_check(0, 0, top_dist - 64, -32, "solid", "hurtbox")) {
			ai_hold_dir("U");
		} else if (x < stage_center) {
			ai_hold_dir("UL");
		} else {
			ai_hold_dir("UR");
		}
		if (has_airdodge || djumps < max_djumps) {
			special_pressed = false;
		}
	}
} else if (edge_dist > 0) {
	// Don't attack if you're offstage and ai_recovering is false.
	if ((state_cat == SC_HITSTUN || state == PS_TUMBLE) &&
	    !block_check(0, 0, 0, 3200, "both", "hurtbox", true)) {
		cancel_actions(1);
	}
}

// Parry projectiles or airdodge from them
if (get_training_cpu_action() == CPU_FIGHT || get_training_cpu_action() == CPU_EVADE) {
	if (projectile_react(7)) {
		if (free && has_airdodge && can_shield) {
			shield_pressed = true;
		} else if (!free) && (state_cat == SC_GROUND_NEUTRAL || can_shield ||
		           state == PS_DASH || state == PS_DASH_START || state == PS_DASH_STOP) {
			ai_hold_dir("N");
			jump_pressed = false;
			shield_pressed = true;
		}
	}
}

// Update attack selection
far_down_attacks = [AT_DAIR];
far_side_attacks = [AT_NSPECIAL, AT_FSPECIAL];
mid_side_attacks = [AT_NSPECIAL, AT_FSPECIAL, AT_DSPECIAL];
neutral_attacks = [AT_FSTRONG, AT_USTRONG, AT_DSTRONG, AT_NSPECIAL, AT_DSPECIAL];
if (!free) {
	if (ai_xdist <= 20 && ai_ydist <= -56) {
		close_up_attacks = [AT_UTILT];
		neutral_attacks = [AT_USTRONG];
	} else if (ai_xdist <= 20) {
		close_up_attacks = [AT_JAB, AT_FTILT, AT_UTILT, AT_DTILT];
	} else {
		close_up_attacks = [AT_JAB, AT_DATTACK, AT_FTILT, AT_DTILT];
	}
} else {
	if (ai_ydist <= -56 && ai_xdist <= 20) {
		close_up_attacks = [AT_UTILT];
		neutral_attacks = [AT_USTRONG];
	} else if (ai_ydist >= 56 && ai_xdist <= 20) {
		close_up_attacks = [AT_JAB, AT_DTILT];
		neutral_attacks = [AT_DSTRONG];
	} else {
		close_up_attacks = [AT_JAB, AT_FTILT];
		neutral_attacks = [AT_FSTRONG];
	}
}
// Know if target is close enough to use USpecial on them
if (targ_dist <= 50) {
	array_insert(close_up_attacks, -1, AT_USPECIAL);
}
close_down_attacks = close_up_attacks;

// ----- Custom AI Functions By Editor Man ----- 
// --- Cancels all actions the AI normally calls beforehand, aside from movement --- 
#define cancel_actions()
// arg0 = Determines what actions that are not movement to forbid pressing
//        0 = All | 1 = Attacks Only | 2 = Jumping and Shielding only

if (argument[0] == 0 || argument[0] == 1) {
	attack_pressed = false;
	special_pressed = false;
	left_strong_pressed = false;
	right_strong_pressed = false;
	up_strong_pressed = false;
	down_strong_pressed = false;
}
if (argument[0] == 0 || argument[0] == 2) {
	jump_pressed = false;
	shield_pressed = false;
}

// --- Checks for ai target's invincibility, mostly through means that I have no idea how else you'd get them --- 
#define get_targ_invince()

with (ai_target) {
	return ((state == PS_ROLL_FORWARD || state == PS_ROLL_BACKWARD) && state_timer < 17) ||
	       ((state == PS_TECH_GROUND || state == PS_AIR_DODGE) && state_timer < 14) ||
	       ((state == PS_TECH_FORWARD || state == PS_TECH_BACKWARD) && state_timer < 20) ||
	       (state == PS_WALL_TECH && state_timer < 16) || (state == PS_PARRY_START) ||
	       (state == PS_PARRY && state_timer < 9);
}

// --- Checks for incoming projectiles at random (returns true or false) --- 
#define projectile_react()
// arg1 = The multiplier to add to distance related to the projectile's speed
// arg2 = The cpu level required for a 100% chance to react (Optional)
//        (0 and lower is the same as 10 or higher, whereas the 100% react
//         is not applied)

// Set Arguments
var proj_distance = argument[0];
if (argument_count > 1) {
	var always_react_lvl = argument[1];
} else {
	var always_react_lvl = 0;
}

// Check for projectiles
var incoming_proj = noone;
with (asset_get("pHitBox")) {
	if (type == 2 && (player != other.player || can_hit_self)) {
		if (hit_priority > 0 && can_hit[other.player] && (damage > 0 || hitstun_factor >= 0 || kb_value > 0 || kb_scale > 0)) {
			if (instance_place(x + (proj_distance * hsp), y + (proj_distance * vsp), other)) {
				var incoming_proj = self;
			}
		}
	}
}
// React Logic
if (instance_exists(incoming_proj) && temp_level > 1) {
	var proj_speed = max(abs(incoming_proj.hsp), abs(incoming_proj.vsp));
	var reaction = 1 + random_func(8, 40 - (4 * temp_level) + round(proj_speed), true);
	if (reaction <= 10 || (temp_level >= always_react_lvl && always_react_lvl > 0)) {
		return true;
	}
}
return false;

// --- Checks for blocks in regions in front of the player (returns true if block is found) --- 
#define block_check()
// arg0 = Farthest distance. (starts at the side bounding box in the desired direction)
// arg1 = Nearest distance. (starts at the side bounding box in the desired direction)
// arg2 = Highest distance. (starts at bottom bounding box)
// arg3 = Lowest distance. (starts at bottom bounding box)
// arg4 = The type of block to check for. (0 = solid, 1 = platform, 2 = both)
//	  Can use strings.
// arg5 = The direction type to follow. Has these options:
//        0 = Front (Default) | 1 = Back | 2 = Left | 3 = Right
//        4 = Toward Target | 5 = Away From Target
//        6 = Toward Stage Center | 7 = Away from Stage Center
//        8 = Character X (Args 0 & 1 become left & right sides respectively)
//        9 = Hurtbox Sides (Args 0 & 1 become left & right sides respectively)
//	  Can also use strings. -Optional.-
// arg6 = Boolean. Include articles in check if true. -Optional-

// Set Arguments
var far_dist = round(argument[0]);
var near_dist = round(argument[1]);
var top_dist = round(argument[2]);
var bot_dist = round(argument[3]);
var block_type = argument[4];

// Get the player's hurtbox ID
if ("hurtboxID" in self && instance_exists(hurtboxID)) {
	var hb_id = hurtboxID; } else { var hb_id = self;
}
// Get direction option
if (argument_count <= 5) {
	var dir_opt = 0;
} else {
	var dir_arg = argument[5];
	switch (dir_arg) {
		case 0: case "front":
			var dir_opt = 0;
		break;
		case 1: case "back":
			var dir_opt = 1;
		break;
		case 2: case "left":
			var dir_opt = 2;
		break;
		case 3: case "right":
			var dir_opt = 3;
		break;
		case 4: case "targ_to":
			var dir_opt = 4;
		break;
		case 5: case "targ_aw":
			var dir_opt = 5;
		break;
		case 6: case "stage_to":
			var dir_opt = 6;
		break;
		case 7: case "stage_aw":
			var dir_opt = 7;
		break;
		case 8: case "x": case "center":
			var dir_opt = 8;
		break;
		case 9: case "hurtbox":
			var dir_opt = 9;
		break;
		default:
			var dir_opt = 0;
			print_debug("Check direction invalid");
		break;
	}
}
// Should I include articles?
if (argument_count >= 7) {
	if (argument[6]) {
		var sol_obj = "par_block";
		var plt_obj = "par_jumpthrough";
	} else {
		var sol_obj = "solid_32_obj";
		var plt_obj = "jumpthrough_32_obj";
	}
} else {
	var sol_obj = "solid_32_obj";
	var plt_obj = "jumpthrough_32_obj";
}
// The types of blocks to check for
switch (block_type) {
	case 0: case "0": case "solid": case "block":
		var find_bs = true;
		var find_ps = false;
	break;
	case 1: case "1": case "jumpthrough": case "platform":
		var find_bs = false;
		var find_ps = true;
	break;
	case 2: case "2": case "both": case "all":
		var find_bs = true;
		var find_ps = true;
	break;
	default:
		var find_bs = false;
		var find_ps = false;
		print_debug("Block type invalid");
	break;
}
var stage_center = room_width / 2;

// Check for blocks or platforms determined by the options above
if (dir_opt == 9) {
	var l_chk = ((hb_id.bbox_left - 2) + far_dist);
	var r_chk = ((hb_id.bbox_right + 2) + near_dist);
} else if (dir_opt == 8) {
	var l_chk = (x + far_dist);
	var r_chk = (x + near_dist);
} else if (spr_dir == -1 && dir_opt == 0) || (spr_dir == 1 && dir_opt == 1) || (dir_opt == 2) ||
	  (dir_opt == 4 && x > ai_target.x) || (dir_opt == 5 && x < ai_target.x) ||
	  (dir_opt == 6 && x > stage_center) || (dir_opt == 7 && x < stage_center) { // Left
	var l_chk = (hb_id.bbox_left - far_dist);
	var r_chk = (hb_id.bbox_left - near_dist);
} else if (spr_dir == 1 && dir_opt == 0) || (spr_dir == -1 && dir_opt == 1) || (dir_opt == 3) ||
	  (dir_opt == 4 && x < ai_target.x) || (dir_opt == 5 && x > ai_target.x) ||
	  (dir_opt == 6 && x < stage_center) || (dir_opt == 7 && x > stage_center) { // Right
	var l_chk = (hb_id.bbox_right + near_dist);
	var r_chk = (hb_id.bbox_right + far_dist);
} else {
	return false;
}
if (collision_rectangle(l_chk, bbox_bottom + top_dist, r_chk, bbox_bottom + bot_dist,
    asset_get(sol_obj), false, true) != noone && find_bs) ||
   (collision_rectangle(l_chk, bbox_bottom + top_dist, r_chk, bbox_bottom + bot_dist,
    asset_get(plt_obj), false, true) != noone && find_ps) {
	return true;
} else {
	return false;
}

// --- Sets the direction the AI should hold --- 
// --- Must be called on every frame when used --- 
#define ai_hold_dir()
// arg1 = Ai hold direction. See switch cases below
// arg2 = Do hard press. Optional

// Set Arguments
var hold_dir = argument[0];
if (argument_count > 1) {
	var do_hard_press = argument[1];
} else {
	var do_hard_press = false;
}

left_pressed = false; right_pressed = false; up_pressed = false; down_pressed = false;
left_hard_pressed = false; right_hard_pressed = false; up_hard_pressed = false; down_hard_pressed = false;
left_down = false; right_down = false; up_down = false; down_down = false;
joy_pad_idle = false;

// Holding this direction
switch (hold_dir) {
	case "N": // Hold Nothing
		joy_pad_idle = true;
	break;
	case "F": // Hold Forward
		left_down = (spr_dir == -1);
		right_down = (spr_dir == 1);
		joy_dir = 90 - (90 * spr_dir);
		if (do_hard_press) {
			left_hard_pressed = (spr_dir == -1);
			right_hard_pressed = (spr_dir == 1);
		}
	break;
	case "B": // Hold Backward
		left_down = (spr_dir == 1);
		right_down = (spr_dir == -1);
		joy_dir = 90 + (90 * spr_dir);
		if (do_hard_press) {
			left_hard_pressed = (spr_dir == 1);
			right_hard_pressed = (spr_dir == -1);
		}
	break;
	case "L": // Hold Left
		left_down = true;
		joy_dir = 180;
		if (do_hard_press) {
			left_hard_pressed = true;
		}
	break;
	case "R": // Hold Right
		right_down = true;
		joy_dir = 0;
		if (do_hard_press) {
			right_hard_pressed = true;
		}
	break;
	case "U": // Hold Upward
		up_down = true;
		joy_dir = 90;
		if (do_hard_press) {
			up_hard_pressed = true;
		}
	break;
	case "D": // Hold Downward
		down_down = true;
		joy_dir = 270;
		if (do_hard_press) {
			down_hard_pressed = true;
		}
	break;
	case "UF": // Hold Up-Forward
		left_down = (spr_dir == -1);
		right_down = (spr_dir == 1);
		up_down = true;
		joy_dir = 90 - (45 * spr_dir);
		if (do_hard_press) {
			left_hard_pressed = (spr_dir == -1);
			right_hard_pressed = (spr_dir == 1);
			up_hard_pressed = true;
		}
	break;
	case "UB": // Hold Up-Backward
		left_down = (spr_dir == 1);
		right_down = (spr_dir == -1);
		up_down = true;
		joy_dir = 90 + (45 * spr_dir);
		if (do_hard_press) {
			left_hard_pressed = (spr_dir == 1);
			right_hard_pressed = (spr_dir == -1);
			up_hard_pressed = true;
		}
	break;
	case "UL": // Hold Up-Left
		left_down = true;
		up_down = true;
		joy_dir = 135;
		if (do_hard_press) {
			left_hard_pressed = true;
			up_hard_pressed = true;
		}
	break;
	case "UR": // Hold Up-Right
		right_down = true;
		up_down = true;
		joy_dir = 45;
		if (do_hard_press) {
			right_hard_pressed = true;
			up_hard_pressed = true;
		}
	break;
	case "DF": // Hold Down-Forward
		left_down = (spr_dir == -1);
		right_down = (spr_dir == 1);
		down_down = true;
		joy_dir = 270 - (45 * spr_dir);
		if (do_hard_press) {
			left_hard_pressed = (spr_dir == -1);
			right_hard_pressed = (spr_dir == 1);
			down_hard_pressed = true;
		}
	break;
	case "DB": // Hold Down-Backward
		left_down = (spr_dir == 1);
		right_down = (spr_dir == -1);
		down_down = true;
		joy_dir = 270 + (45 * spr_dir);
		if (do_hard_press) {
			left_hard_pressed = (spr_dir == 1);
			right_hard_pressed = (spr_dir == -1);
			down_hard_pressed = true;
		}
	break;
	case "DL": // Hold Down-Left
		left_down = true;
		down_down = true;
		joy_dir = 225;
		if (do_hard_press) {
			left_hard_pressed = true;
			down_hard_pressed = true;
		}
	break;
	case "DR": // Hold Down-Right
		right_down = true;
		down_down = true;
		joy_dir = 315;
		if (do_hard_press) {
			right_hard_pressed = true;
			down_hard_pressed = true;
		}
	break;
	case "TARG": // Toward Target
		if (ai_target != self) {
			joy_pad_idle = false;
			joy_dir = point_direction(x + (hsp * 2), y + (vsp * 2),
				  ai_target.x + (ai_target.hsp * 2),
				  ai_target.y + (ai_target.vsp * 2));
			left_down = (joy_dir >= 108 && joy_dir <= 252);
			right_down = (joy_dir <= 73 || joy_dir >= 287);
			up_down = (joy_dir >= 25 && joy_dir <= 155);
			down_down = (joy_dir >= 206 && joy_dir <= 335);
			if (do_hard_press) {
				left_hard_pressed = left_down;
				right_hard_pressed = right_down;
				up_hard_pressed = up_down;
				down_hard_pressed = down_down;
			}
		} else {
			joy_pad_idle = true;
		}
	break;
}
