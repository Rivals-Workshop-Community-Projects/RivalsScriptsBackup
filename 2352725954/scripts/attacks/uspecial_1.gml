set_attack_value(AT_USPECIAL_1, AG_CATEGORY, 2);
set_attack_value(AT_USPECIAL_1, AG_SPRITE, sprite_get("uspecial_1"));
set_attack_value(AT_USPECIAL_1, AG_NUM_WINDOWS, 7);
set_attack_value(AT_USPECIAL_1, AG_OFF_LEDGE, 0);
set_attack_value(AT_USPECIAL_1, AG_USES_CUSTOM_GRAVITY, 1);
set_attack_value(AT_USPECIAL_1, AG_HURTBOX_SPRITE, sprite_get("uspecial_1_hurt"));

//startup
set_window_value(AT_USPECIAL_1, 1, AG_WINDOW_TYPE, 0);
set_window_value(AT_USPECIAL_1, 1, AG_WINDOW_LENGTH, 12);
set_window_value(AT_USPECIAL_1, 1, AG_WINDOW_ANIM_FRAMES, 3);
set_window_value(AT_USPECIAL_1, 1, AG_WINDOW_HAS_SFX, 1);
set_window_value(AT_USPECIAL_1, 1, AG_WINDOW_SFX, sound_get("sfx_uspec1rise"));
set_window_value(AT_USPECIAL_1, 1, AG_WINDOW_SFX_FRAME, 11);
set_window_value(AT_USPECIAL_1, 1, AG_WINDOW_CUSTOM_GRAVITY, 1);

//rise
set_window_value(AT_USPECIAL_1, 2, AG_WINDOW_TYPE, 0);
set_window_value(AT_USPECIAL_1, 2, AG_WINDOW_LENGTH, 12);
set_window_value(AT_USPECIAL_1, 2, AG_WINDOW_ANIM_FRAMES, 4);
set_window_value(AT_USPECIAL_1, 2, AG_WINDOW_ANIM_FRAME_START, 3);
set_window_value(AT_USPECIAL_1, 2, AG_WINDOW_HSPEED, 0);
set_window_value(AT_USPECIAL_1, 2, AG_WINDOW_HSPEED_TYPE, 2);
set_window_value(AT_USPECIAL_1, 2, AG_WINDOW_VSPEED, -16);
set_window_value(AT_USPECIAL_1, 2, AG_WINDOW_VSPEED_TYPE, 2);
set_window_value(AT_USPECIAL_1, 2, AG_WINDOW_CUSTOM_GRAVITY, 0.5);

//hover at top
set_window_value(AT_USPECIAL_1, 3, AG_WINDOW_TYPE, 0);
set_window_value(AT_USPECIAL_1, 3, AG_WINDOW_LENGTH, 14);
set_window_value(AT_USPECIAL_1, 3, AG_WINDOW_ANIM_FRAMES, 3);
set_window_value(AT_USPECIAL_1, 3, AG_WINDOW_ANIM_FRAME_START, 7);
set_window_value(AT_USPECIAL_1, 3, AG_WINDOW_HAS_SFX, 1);
set_window_value(AT_USPECIAL_1, 3, AG_WINDOW_SFX, sound_get("sfx_uspec1fall"));
set_window_value(AT_USPECIAL_1, 3, AG_WINDOW_SFX_FRAME, 13);
set_window_value(AT_USPECIAL_1, 3, AG_WINDOW_HAS_CUSTOM_FRICTION, 1);
set_window_value(AT_USPECIAL_1, 3, AG_WINDOW_CUSTOM_AIR_FRICTION, 0);
set_window_value(AT_USPECIAL_1, 3, AG_WINDOW_CUSTOM_GROUND_FRICTION, 0);
set_window_value(AT_USPECIAL_1, 3, AG_WINDOW_CUSTOM_GRAVITY, 2);

//drastic drop off
set_window_value(AT_USPECIAL_1, 4, AG_WINDOW_TYPE, 9);
set_window_value(AT_USPECIAL_1, 4, AG_WINDOW_LENGTH, 6);
set_window_value(AT_USPECIAL_1, 4, AG_WINDOW_ANIM_FRAMES, 2);
set_window_value(AT_USPECIAL_1, 4, AG_WINDOW_ANIM_FRAME_START, 10);
set_window_value(AT_USPECIAL_1, 4, AG_WINDOW_HSPEED, 0);
set_window_value(AT_USPECIAL_1, 4, AG_WINDOW_HSPEED_TYPE, 1);
set_window_value(AT_USPECIAL_1, 4, AG_WINDOW_VSPEED, 22);
set_window_value(AT_USPECIAL_1, 4, AG_WINDOW_VSPEED_TYPE, 2);
set_window_value(AT_USPECIAL_1, 4, AG_WINDOW_CUSTOM_GRAVITY, 0);

//land
set_window_value(AT_USPECIAL_1, 5, AG_WINDOW_TYPE, 1);
set_window_value(AT_USPECIAL_1, 5, AG_WINDOW_LENGTH, 9);
set_window_value(AT_USPECIAL_1, 5, AG_WINDOW_ANIM_FRAMES, 3);
set_window_value(AT_USPECIAL_1, 5, AG_WINDOW_ANIM_FRAME_START, 12);
set_window_value(AT_USPECIAL_1, 5, AG_WINDOW_CUSTOM_GRAVITY, 0);

set_window_value(AT_USPECIAL_1, 6, AG_WINDOW_TYPE, 1);
set_window_value(AT_USPECIAL_1, 6, AG_WINDOW_LENGTH, 11);
set_window_value(AT_USPECIAL_1, 6, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(AT_USPECIAL_1, 6, AG_WINDOW_ANIM_FRAME_START, 15);
set_window_value(AT_USPECIAL_1, 6, AG_WINDOW_CUSTOM_GRAVITY, 0);

set_window_value(AT_USPECIAL_1, 7, AG_WINDOW_TYPE, 1);
set_window_value(AT_USPECIAL_1, 7, AG_WINDOW_LENGTH, 10);
set_window_value(AT_USPECIAL_1, 7, AG_WINDOW_ANIM_FRAMES, 2);
set_window_value(AT_USPECIAL_1, 7, AG_WINDOW_ANIM_FRAME_START, 16);
set_window_value(AT_USPECIAL_1, 7, AG_WINDOW_CUSTOM_GRAVITY, 1);



set_num_hitboxes(AT_USPECIAL_1, 3);

//Rising hit
set_hitbox_value(AT_USPECIAL_1, 1, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_USPECIAL_1, 1, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_USPECIAL_1, 1, HG_WINDOW, 2);
set_hitbox_value(AT_USPECIAL_1, 1, HG_LIFETIME, 6);
set_hitbox_value(AT_USPECIAL_1, 1, HG_HITBOX_X, 38);
set_hitbox_value(AT_USPECIAL_1, 1, HG_HITBOX_Y, -30);
set_hitbox_value(AT_USPECIAL_1, 1, HG_WIDTH, 60);
set_hitbox_value(AT_USPECIAL_1, 1, HG_HEIGHT, 74);
set_hitbox_value(AT_USPECIAL_1, 1, HG_SHAPE, 2);
set_hitbox_value(AT_USPECIAL_1, 1, HG_PRIORITY, 1);
set_hitbox_value(AT_USPECIAL_1, 1, HG_DAMAGE, 4);
set_hitbox_value(AT_USPECIAL_1, 1, HG_ANGLE, 85);
set_hitbox_value(AT_USPECIAL_1, 1, HG_BASE_KNOCKBACK, 11);
set_hitbox_value(AT_USPECIAL_1, 1, HG_FINAL_BASE_KNOCKBACK, 6);
set_hitbox_value(AT_USPECIAL_1, 1, HG_KNOCKBACK_SCALING, 0);
set_hitbox_value(AT_USPECIAL_1, 1, HG_BASE_HITPAUSE, 7);
set_hitbox_value(AT_USPECIAL_1, 1, HG_HITPAUSE_SCALING, 0);
set_hitbox_value(AT_USPECIAL_1, 1, HG_VISUAL_EFFECT, 303);
set_hitbox_value(AT_USPECIAL_1, 1, HG_HIT_SFX, sound_get("sfx_swordmedium"));
set_hitbox_value(AT_USPECIAL_1, 1, HG_HITSTUN_MULTIPLIER, 1.2);
set_hitbox_value(AT_USPECIAL_1, 1, HG_DRIFT_MULTIPLIER, 0.5);
set_hitbox_value(AT_USPECIAL_1, 1, HG_TECHABLE, 3);

//Falling hit
set_hitbox_value(AT_USPECIAL_1, 2, HG_HITBOX_GROUP, 1);
set_hitbox_value(AT_USPECIAL_1, 2, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_USPECIAL_1, 2, HG_WINDOW, 4);
set_hitbox_value(AT_USPECIAL_1, 2, HG_LIFETIME, 6);
set_hitbox_value(AT_USPECIAL_1, 2, HG_HITBOX_X, 0);
set_hitbox_value(AT_USPECIAL_1, 2, HG_HITBOX_Y, -8);
set_hitbox_value(AT_USPECIAL_1, 2, HG_WIDTH, 46);
set_hitbox_value(AT_USPECIAL_1, 2, HG_HEIGHT, 60);
set_hitbox_value(AT_USPECIAL_1, 2, HG_PRIORITY, 1);
set_hitbox_value(AT_USPECIAL_1, 2, HG_DAMAGE, 4);
set_hitbox_value(AT_USPECIAL_1, 2, HG_ANGLE, 270);
set_hitbox_value(AT_USPECIAL_1, 2, HG_BASE_KNOCKBACK, 8);
set_hitbox_value(AT_USPECIAL_1, 2, HG_KNOCKBACK_SCALING, 0.2);
set_hitbox_value(AT_USPECIAL_1, 2, HG_BASE_HITPAUSE, 7);
set_hitbox_value(AT_USPECIAL_1, 2, HG_HITPAUSE_SCALING, 0);
set_hitbox_value(AT_USPECIAL_1, 2, HG_VISUAL_EFFECT, 305);
set_hitbox_value(AT_USPECIAL_1, 2, HG_HIT_SFX, sound_get("sfx_swordlight"));
set_hitbox_value(AT_USPECIAL_1, 2, HG_HITSTUN_MULTIPLIER, 0.8);
set_hitbox_value(AT_USPECIAL_1, 2, HG_DRIFT_MULTIPLIER, 0.5);
set_hitbox_value(AT_USPECIAL_1, 2, HG_TECHABLE, 3);

//Land
set_hitbox_value(AT_USPECIAL_1, 3, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_USPECIAL_1, 3, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_USPECIAL_1, 3, HG_WINDOW, 10);
set_hitbox_value(AT_USPECIAL_1, 3, HG_LIFETIME, 6);
set_hitbox_value(AT_USPECIAL_1, 3, HG_HITBOX_X, 0);
set_hitbox_value(AT_USPECIAL_1, 3, HG_HITBOX_Y, -21);
set_hitbox_value(AT_USPECIAL_1, 3, HG_WIDTH, 126);
set_hitbox_value(AT_USPECIAL_1, 3, HG_HEIGHT, 39);
set_hitbox_value(AT_USPECIAL_1, 3, HG_SHAPE, 2);
set_hitbox_value(AT_USPECIAL_1, 3, HG_PRIORITY, 1);
set_hitbox_value(AT_USPECIAL_1, 3, HG_DAMAGE, 8);
set_hitbox_value(AT_USPECIAL_1, 3, HG_ANGLE, 50);
set_hitbox_value(AT_USPECIAL_1, 3, HG_ANGLE_FLIPPER, 6);
set_hitbox_value(AT_USPECIAL_1, 3, HG_BASE_KNOCKBACK, 8);
set_hitbox_value(AT_USPECIAL_1, 3, HG_KNOCKBACK_SCALING, 0.6);
set_hitbox_value(AT_USPECIAL_1, 3, HG_BASE_HITPAUSE, 10);
set_hitbox_value(AT_USPECIAL_1, 3, HG_HITPAUSE_SCALING, 0.5);
set_hitbox_value(AT_USPECIAL_1, 3, HG_VISUAL_EFFECT, 304);
set_hitbox_value(AT_USPECIAL_1, 3, HG_HIT_SFX, sound_get("sfx_swordheavy"));
set_hitbox_value(AT_USPECIAL_1, 3, HG_HITSTUN_MULTIPLIER, 1);
set_hitbox_value(AT_USPECIAL_1, 3, HG_DRIFT_MULTIPLIER, 1);

//secret DI disabling rising hit
set_hitbox_value(AT_USPECIAL_1, 4, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_USPECIAL_1, 4, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_USPECIAL_1, 4, HG_WINDOW, 10);
set_hitbox_value(AT_USPECIAL_1, 4, HG_LIFETIME, 2);
set_hitbox_value(AT_USPECIAL_1, 4, HG_HITBOX_X, 38);
set_hitbox_value(AT_USPECIAL_1, 4, HG_HITBOX_Y, -30);
set_hitbox_value(AT_USPECIAL_1, 4, HG_WIDTH, 80);
set_hitbox_value(AT_USPECIAL_1, 4, HG_HEIGHT, 94);
set_hitbox_value(AT_USPECIAL_1, 4, HG_SHAPE, 2);
set_hitbox_value(AT_USPECIAL_1, 4, HG_PRIORITY, 2);
set_hitbox_value(AT_USPECIAL_1, 4, HG_DAMAGE, 0);
set_hitbox_value(AT_USPECIAL_1, 4, HG_ANGLE, 85);
set_hitbox_value(AT_USPECIAL_1, 4, HG_BASE_KNOCKBACK, 11);
set_hitbox_value(AT_USPECIAL_1, 4, HG_KNOCKBACK_SCALING, 0);
set_hitbox_value(AT_USPECIAL_1, 4, HG_BASE_HITPAUSE, 0);
set_hitbox_value(AT_USPECIAL_1, 4, HG_VISUAL_EFFECT, 1);
set_hitbox_value(AT_USPECIAL_1, 4, HG_HITSTUN_MULTIPLIER, 1.2);
set_hitbox_value(AT_USPECIAL_1, 4, HG_DRIFT_MULTIPLIER, 0.5);
set_hitbox_value(AT_USPECIAL_1, 4, HG_TECHABLE, 3);