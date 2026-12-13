// Attacks are constantly determined at the bottom of ai_update.
// This way, it can be modified easier, and can make errors more
// obvious.

ai_dodge_dir = -1;
ai_commit_dir = 0;

ai_h_reach_dir = 0;
ai_v_reach_dir = 0;
ai_block_lx = x;
ai_block_rx = x;

ai_wall_pass = 0;
ai_no_wave = 0;

ai_ledge_checked = false;
ai_l_ledge = 0;
ai_r_ledge = 0;
ai_recover_dir = 0;
ai_recover_end = 0;

check_obj = noone;
stage_left = room_width / 2;
stage_right = room_width / 2;
stage_top = get_stage_data(SD_Y_POS);
