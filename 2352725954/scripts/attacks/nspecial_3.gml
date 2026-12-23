set_attack_value(AT_NSPECIAL_3, AG_CATEGORY, 2);
set_attack_value(AT_NSPECIAL_3, AG_SPRITE, sprite_get("nspecial_3"));
set_attack_value(AT_NSPECIAL_3, AG_AIR_SPRITE, sprite_get("nspecial_3_air"));
set_attack_value(AT_NSPECIAL_3, AG_NUM_WINDOWS, 8);
set_attack_value(AT_NSPECIAL_3, AG_HURTBOX_SPRITE, sprite_get("nspecial_3_hurt"));
set_attack_value(AT_NSPECIAL_3, AG_HURTBOX_AIR_SPRITE, sprite_get("nspecial_3_air_hurt"));

//skipping some frames
//pre-charge startup
set_window_value(AT_NSPECIAL_3, 1, AG_WINDOW_LENGTH, 5);
set_window_value(AT_NSPECIAL_3, 1, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(AT_NSPECIAL_3, 1, AG_WINDOW_ANIM_FRAME_START, 0);
//charge
set_window_value(AT_NSPECIAL_3, 2, AG_WINDOW_TYPE, 9);
set_window_value(AT_NSPECIAL_3, 2, AG_WINDOW_LENGTH, 12);
set_window_value(AT_NSPECIAL_3, 2, AG_WINDOW_ANIM_FRAMES, 4);
set_window_value(AT_NSPECIAL_3, 2, AG_WINDOW_ANIM_FRAME_START, 1);
//post-charge startup
set_window_value(AT_NSPECIAL_3, 3, AG_WINDOW_LENGTH, 5);
set_window_value(AT_NSPECIAL_3, 3, AG_WINDOW_ANIM_FRAMES, 2);
set_window_value(AT_NSPECIAL_3, 3, AG_WINDOW_ANIM_FRAME_START, 5);

//stabs 1
set_window_value(AT_NSPECIAL_3, 4, AG_WINDOW_LENGTH, 18);
set_window_value(AT_NSPECIAL_3, 4, AG_WINDOW_ANIM_FRAMES, 6);
set_window_value(AT_NSPECIAL_3, 4, AG_WINDOW_ANIM_FRAME_START, 7);
//stabs 2
set_window_value(AT_NSPECIAL_3, 5, AG_WINDOW_LENGTH, 11);
set_window_value(AT_NSPECIAL_3, 5, AG_WINDOW_ANIM_FRAMES, 4);
set_window_value(AT_NSPECIAL_3, 5, AG_WINDOW_ANIM_FRAME_START, 7);

//final hit startup
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_LENGTH, 8);
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_ANIM_FRAMES, 5);
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_ANIM_FRAME_START, 13);
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_HAS_SFX, 1);
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_SFX, asset_get("sfx_swipe_heavy2"));
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_SFX_FRAME, 7);
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_HAS_CUSTOM_FRICTION, 1);
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_CUSTOM_GROUND_FRICTION, 0.3);
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_CUSTOM_AIR_FRICTION, 0.05);
//final hit active
set_window_value(AT_NSPECIAL_3, 7, AG_WINDOW_LENGTH, 4);
set_window_value(AT_NSPECIAL_3, 7, AG_WINDOW_ANIM_FRAMES, 2);
set_window_value(AT_NSPECIAL_3, 7, AG_WINDOW_ANIM_FRAME_START, 18);

//endlag
set_window_value(AT_NSPECIAL_3, 8, AG_WINDOW_LENGTH, 30);
set_window_value(AT_NSPECIAL_3, 8, AG_WINDOW_ANIM_FRAMES, 7);
set_window_value(AT_NSPECIAL_3, 8, AG_WINDOW_ANIM_FRAME_START, 20);
set_window_value(AT_NSPECIAL_3, 8, AG_WINDOW_HAS_CUSTOM_FRICTION, 1);
set_window_value(AT_NSPECIAL_3, 8, AG_WINDOW_CUSTOM_GROUND_FRICTION, 0.1);
set_window_value(AT_NSPECIAL_3, 8, AG_WINDOW_CUSTOM_AIR_FRICTION, 0.05);

set_num_hitboxes(AT_NSPECIAL_3, 6);

set_hitbox_value(AT_NSPECIAL_3, 1, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_WINDOW, 4);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_LIFETIME, 3);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_HITBOX_X, 59);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_HITBOX_Y, -49);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_WIDTH, 95);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_HEIGHT, 45);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_SHAPE, 0);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_PRIORITY, 1);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_DAMAGE, 1);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_ANGLE, 65);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_ANGLE_FLIPPER, 4);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_BASE_KNOCKBACK, 3);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_BASE_HITPAUSE, 2);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_VISUAL_EFFECT, 4);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_HIT_SFX, sound_get("sfx_swordlight"));
set_hitbox_value(AT_NSPECIAL_3, 1, HG_TECHABLE, 3);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_SDI_MULTIPLIER, 0.2);
set_hitbox_value(AT_NSPECIAL_3, 1, HG_EXTRA_HITPAUSE, 2);

set_hitbox_value(AT_NSPECIAL_3, 2, HG_PARENT_HITBOX, 1);
set_hitbox_value(AT_NSPECIAL_3, 2, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_NSPECIAL_3, 2, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_NSPECIAL_3, 2, HG_WINDOW, 4);
set_hitbox_value(AT_NSPECIAL_3, 2, HG_WINDOW_CREATION_FRAME, 6);
set_hitbox_value(AT_NSPECIAL_3, 2, HG_LIFETIME, 3);
set_hitbox_value(AT_NSPECIAL_3, 2, HG_HITBOX_X, 59);
set_hitbox_value(AT_NSPECIAL_3, 2, HG_HITBOX_Y, -39);

set_hitbox_value(AT_NSPECIAL_3, 3, HG_PARENT_HITBOX, 1);
set_hitbox_value(AT_NSPECIAL_3, 3, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_NSPECIAL_3, 3, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_NSPECIAL_3, 3, HG_WINDOW, 4);
set_hitbox_value(AT_NSPECIAL_3, 3, HG_WINDOW_CREATION_FRAME, 12);
set_hitbox_value(AT_NSPECIAL_3, 3, HG_LIFETIME, 3);
set_hitbox_value(AT_NSPECIAL_3, 3, HG_HITBOX_X, 59);
set_hitbox_value(AT_NSPECIAL_3, 3, HG_HITBOX_Y, -26);

set_hitbox_value(AT_NSPECIAL_3, 4, HG_PARENT_HITBOX, 1);
set_hitbox_value(AT_NSPECIAL_3, 4, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_NSPECIAL_3, 4, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_NSPECIAL_3, 4, HG_WINDOW, 5);
set_hitbox_value(AT_NSPECIAL_3, 4, HG_LIFETIME, 3);
set_hitbox_value(AT_NSPECIAL_3, 4, HG_HITBOX_X, 59);
set_hitbox_value(AT_NSPECIAL_3, 4, HG_HITBOX_Y, -49);

set_hitbox_value(AT_NSPECIAL_3, 5, HG_PARENT_HITBOX, 1);
set_hitbox_value(AT_NSPECIAL_3, 5, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_NSPECIAL_3, 5, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_NSPECIAL_3, 5, HG_WINDOW, 5);
set_hitbox_value(AT_NSPECIAL_3, 5, HG_WINDOW_CREATION_FRAME, 6);
set_hitbox_value(AT_NSPECIAL_3, 5, HG_LIFETIME, 3);
set_hitbox_value(AT_NSPECIAL_3, 5, HG_HITBOX_X, 59);
set_hitbox_value(AT_NSPECIAL_3, 5, HG_HITBOX_Y, -39);

//final hit
set_hitbox_value(AT_NSPECIAL_3, 6, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_WINDOW, 7);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_LIFETIME, 4);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_HITBOX_X, 38);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_HITBOX_Y, -47);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_WIDTH, 80);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_HEIGHT, 90);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_SHAPE, 0);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_PRIORITY, 1);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_DAMAGE, 6);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_ANGLE, 45);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_BASE_KNOCKBACK, 8);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_KNOCKBACK_SCALING, 0.6);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_BASE_HITPAUSE, 8);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_HITPAUSE_SCALING, 0.8);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_VISUAL_EFFECT, 148);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_HIT_SFX, sound_get("sfx_swordheavy"));
set_hitbox_value(AT_NSPECIAL_3, 6, HG_TECHABLE, 0);
set_hitbox_value(AT_NSPECIAL_3, 6, HG_SDI_MULTIPLIER, 1);

/* frame data with all frames
//pre-charge startup
set_window_value(AT_NSPECIAL_3, 1, AG_WINDOW_LENGTH, 5);
set_window_value(AT_NSPECIAL_3, 1, AG_WINDOW_ANIM_FRAMES, 3);
//charge
set_window_value(AT_NSPECIAL_3, 2, AG_WINDOW_TYPE, 9);
set_window_value(AT_NSPECIAL_3, 2, AG_WINDOW_LENGTH, 12);
set_window_value(AT_NSPECIAL_3, 2, AG_WINDOW_ANIM_FRAMES, 4);
set_window_value(AT_NSPECIAL_3, 2, AG_WINDOW_ANIM_FRAME_START, 3);
//post-charge startup
set_window_value(AT_NSPECIAL_3, 3, AG_WINDOW_LENGTH, 5);
set_window_value(AT_NSPECIAL_3, 3, AG_WINDOW_ANIM_FRAMES, 3);
set_window_value(AT_NSPECIAL_3, 3, AG_WINDOW_ANIM_FRAME_START, 7);

//stabs 1
set_window_value(AT_NSPECIAL_3, 4, AG_WINDOW_LENGTH, 18);
set_window_value(AT_NSPECIAL_3, 4, AG_WINDOW_ANIM_FRAMES, 9);
set_window_value(AT_NSPECIAL_3, 4, AG_WINDOW_ANIM_FRAME_START, 10);
//stabs 2
set_window_value(AT_NSPECIAL_3, 5, AG_WINDOW_LENGTH, 11);
set_window_value(AT_NSPECIAL_3, 5, AG_WINDOW_ANIM_FRAMES, 6);
set_window_value(AT_NSPECIAL_3, 5, AG_WINDOW_ANIM_FRAME_START, 10);

//final hit startup
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_LENGTH, 6);
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_ANIM_FRAMES, 5);
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_ANIM_FRAME_START, 19);
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_HAS_SFX, 1);
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_SFX, asset_get("sfx_swipe_heavy2"));
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_SFX_FRAME, 5);
//final hit active
set_window_value(AT_NSPECIAL_3, 7, AG_WINDOW_LENGTH, 4);
set_window_value(AT_NSPECIAL_3, 7, AG_WINDOW_ANIM_FRAMES, 2);
set_window_value(AT_NSPECIAL_3, 7, AG_WINDOW_ANIM_FRAME_START, 24);

//endlag
set_window_value(AT_NSPECIAL_3, 8, AG_WINDOW_LENGTH, 30);
set_window_value(AT_NSPECIAL_3, 8, AG_WINDOW_ANIM_FRAMES, 8);
set_window_value(AT_NSPECIAL_3, 8, AG_WINDOW_ANIM_FRAME_START, 26);

//skipping some frames
//pre-charge startup
set_window_value(AT_NSPECIAL_3, 1, AG_WINDOW_LENGTH, 5);
set_window_value(AT_NSPECIAL_3, 1, AG_WINDOW_ANIM_FRAMES, 2);
set_window_value(AT_NSPECIAL_3, 2, AG_WINDOW_ANIM_FRAME_START, 1);
//charge
set_window_value(AT_NSPECIAL_3, 2, AG_WINDOW_TYPE, 9);
set_window_value(AT_NSPECIAL_3, 2, AG_WINDOW_LENGTH, 12);
set_window_value(AT_NSPECIAL_3, 2, AG_WINDOW_ANIM_FRAMES, 4);
set_window_value(AT_NSPECIAL_3, 2, AG_WINDOW_ANIM_FRAME_START, 3);
//post-charge startup
set_window_value(AT_NSPECIAL_3, 3, AG_WINDOW_LENGTH, 5);
set_window_value(AT_NSPECIAL_3, 3, AG_WINDOW_ANIM_FRAMES, 2);
set_window_value(AT_NSPECIAL_3, 3, AG_WINDOW_ANIM_FRAME_START, 8);

//stabs 1
set_window_value(AT_NSPECIAL_3, 4, AG_WINDOW_LENGTH, 18);
set_window_value(AT_NSPECIAL_3, 4, AG_WINDOW_ANIM_FRAMES, 9);
set_window_value(AT_NSPECIAL_3, 4, AG_WINDOW_ANIM_FRAME_START, 10);
//stabs 2
set_window_value(AT_NSPECIAL_3, 5, AG_WINDOW_LENGTH, 11);
set_window_value(AT_NSPECIAL_3, 5, AG_WINDOW_ANIM_FRAMES, 6);
set_window_value(AT_NSPECIAL_3, 5, AG_WINDOW_ANIM_FRAME_START, 10);

//final hit startup
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_LENGTH, 6);
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_ANIM_FRAMES, 3);
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_ANIM_FRAME_START, 21);
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_HAS_SFX, 1);
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_SFX, asset_get("sfx_swipe_heavy2"));
set_window_value(AT_NSPECIAL_3, 6, AG_WINDOW_SFX_FRAME, 5);
//final hit active
set_window_value(AT_NSPECIAL_3, 7, AG_WINDOW_LENGTH, 4);
set_window_value(AT_NSPECIAL_3, 7, AG_WINDOW_ANIM_FRAMES, 2);
set_window_value(AT_NSPECIAL_3, 7, AG_WINDOW_ANIM_FRAME_START, 24);

//endlag
set_window_value(AT_NSPECIAL_3, 8, AG_WINDOW_LENGTH, 30);
set_window_value(AT_NSPECIAL_3, 8, AG_WINDOW_ANIM_FRAMES, 8);
set_window_value(AT_NSPECIAL_3, 8, AG_WINDOW_ANIM_FRAME_START, 26);
*/