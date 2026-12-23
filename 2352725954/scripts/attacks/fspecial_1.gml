set_attack_value(AT_FSPECIAL_1, AG_CATEGORY, 2);
set_attack_value(AT_FSPECIAL_1, AG_SPRITE, sprite_get("fspecial_1"));
set_attack_value(AT_FSPECIAL_1, AG_NUM_WINDOWS, 4);
set_attack_value(AT_FSPECIAL_1, AG_HURTBOX_SPRITE, sprite_get("fspecial_1_hurt"));
set_attack_value(AT_FSPECIAL_1, AG_OFF_LEDGE, 1);
set_attack_value(AT_FSPECIAL_1, AG_USES_CUSTOM_GRAVITY, 1);

//startup
set_window_value(AT_FSPECIAL_1, 1, AG_WINDOW_TYPE, 1);
set_window_value(AT_FSPECIAL_1, 1, AG_WINDOW_LENGTH, 20);
set_window_value(AT_FSPECIAL_1, 1, AG_WINDOW_ANIM_FRAMES, 4);
set_window_value(AT_FSPECIAL_1, 1, AG_WINDOW_CUSTOM_GRAVITY, 0.8);
//startup 2
set_window_value(AT_FSPECIAL_1, 2, AG_WINDOW_TYPE, 1);
set_window_value(AT_FSPECIAL_1, 2, AG_WINDOW_LENGTH, 3);
set_window_value(AT_FSPECIAL_1, 2, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(AT_FSPECIAL_1, 2, AG_WINDOW_ANIM_FRAME_START, 4);
set_window_value(AT_FSPECIAL_1, 2, AG_WINDOW_HAS_SFX, 1);
set_window_value(AT_FSPECIAL_1, 2, AG_WINDOW_SFX, sound_get("sfx_fspec1spin"));
set_window_value(AT_FSPECIAL_1, 2, AG_WINDOW_SFX_FRAME, 2);
set_window_value(AT_FSPECIAL_1, 2, AG_WINDOW_CUSTOM_GRAVITY, 1);

//fly
set_window_value(AT_FSPECIAL_1, 3, AG_WINDOW_TYPE, 9);
set_window_value(AT_FSPECIAL_1, 3, AG_WINDOW_LENGTH, 6);
set_window_value(AT_FSPECIAL_1, 3, AG_WINDOW_ANIM_FRAMES, 3);
set_window_value(AT_FSPECIAL_1, 3, AG_WINDOW_ANIM_FRAME_START, 5);
//set_window_value(AT_FSPECIAL_1, 3, AG_WINDOW_HSPEED, 10);
//set_window_value(AT_FSPECIAL_1, 3, AG_WINDOW_HSPEED_TYPE, 2);
//set_window_value(AT_FSPECIAL_1, 3, AG_WINDOW_VSPEED, 0);
//set_window_value(AT_FSPECIAL_1, 3, AG_WINDOW_VSPEED_TYPE, 2);
set_window_value(AT_FSPECIAL_1, 3, AG_WINDOW_HAS_CUSTOM_FRICTION, 1);
set_window_value(AT_FSPECIAL_1, 3, AG_WINDOW_CUSTOM_GRAVITY, 0.2);

//whiff end
set_window_value(AT_FSPECIAL_1, 4, AG_WINDOW_TYPE, 1);
set_window_value(AT_FSPECIAL_1, 4, AG_WINDOW_LENGTH, 30);
set_window_value(AT_FSPECIAL_1, 4, AG_WINDOW_ANIM_FRAMES, 4);
set_window_value(AT_FSPECIAL_1, 4, AG_WINDOW_ANIM_FRAME_START, 8);
set_window_value(AT_FSPECIAL_1, 4, AG_WINDOW_HAS_CUSTOM_FRICTION, 1);
set_window_value(AT_FSPECIAL_1, 4, AG_WINDOW_CUSTOM_GROUND_FRICTION, 0.6);
set_window_value(AT_FSPECIAL_1, 4, AG_WINDOW_CUSTOM_AIR_FRICTION, 0.6);
set_window_value(AT_FSPECIAL_1, 4, AG_WINDOW_CUSTOM_GRAVITY, 0.5);

//hit
set_window_value(AT_FSPECIAL_1, 5, AG_WINDOW_TYPE, 1);
set_window_value(AT_FSPECIAL_1, 5, AG_WINDOW_LENGTH, 3);
set_window_value(AT_FSPECIAL_1, 5, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(AT_FSPECIAL_1, 5, AG_WINDOW_ANIM_FRAME_START, 12);
set_window_value(AT_FSPECIAL_1, 5, AG_WINDOW_HSPEED, -4);
set_window_value(AT_FSPECIAL_1, 5, AG_WINDOW_HSPEED_TYPE, 1);
set_window_value(AT_FSPECIAL_1, 5, AG_WINDOW_VSPEED, -7);
set_window_value(AT_FSPECIAL_1, 5, AG_WINDOW_VSPEED_TYPE, 1);
set_window_value(AT_FSPECIAL_1, 5, AG_WINDOW_CUSTOM_GRAVITY, 1.2);

//endlag 1
set_window_value(AT_FSPECIAL_1, 6, AG_WINDOW_TYPE, 1);
set_window_value(AT_FSPECIAL_1, 6, AG_WINDOW_LENGTH, 12);
set_window_value(AT_FSPECIAL_1, 6, AG_WINDOW_ANIM_FRAMES, 3);
set_window_value(AT_FSPECIAL_1, 6, AG_WINDOW_ANIM_FRAME_START, 13);
set_window_value(AT_FSPECIAL_1, 6, AG_WINDOW_CUSTOM_GRAVITY, 1.2);

//endlag 2
set_window_value(AT_FSPECIAL_1, 7, AG_WINDOW_TYPE, 1);
set_window_value(AT_FSPECIAL_1, 7, AG_WINDOW_LENGTH, 15);
set_window_value(AT_FSPECIAL_1, 7, AG_WINDOW_ANIM_FRAMES, 3);
set_window_value(AT_FSPECIAL_1, 7, AG_WINDOW_ANIM_FRAME_START, 16);
set_window_value(AT_FSPECIAL_1, 7, AG_WINDOW_CUSTOM_GRAVITY, 1);

set_num_hitboxes(AT_FSPECIAL_1, 2);

//detection hitbox
set_hitbox_value(AT_FSPECIAL_1, 1, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_FSPECIAL_1, 1, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_FSPECIAL_1, 1, HG_WINDOW, 3);
set_hitbox_value(AT_FSPECIAL_1, 1, HG_LIFETIME, 6);
set_hitbox_value(AT_FSPECIAL_1, 1, HG_HITBOX_X, 15);
set_hitbox_value(AT_FSPECIAL_1, 1, HG_HITBOX_Y, -38);
set_hitbox_value(AT_FSPECIAL_1, 1, HG_WIDTH, 60);
set_hitbox_value(AT_FSPECIAL_1, 1, HG_HEIGHT, 85);
set_hitbox_value(AT_FSPECIAL_1, 1, HG_SHAPE, 0);
set_hitbox_value(AT_FSPECIAL_1, 1, HG_PRIORITY, 1);
set_hitbox_value(AT_FSPECIAL_1, 1, HG_DAMAGE, 0);
set_hitbox_value(AT_FSPECIAL_1, 1, HG_ANGLE, 0);
set_hitbox_value(AT_FSPECIAL_1, 1, HG_BASE_KNOCKBACK, 0);
set_hitbox_value(AT_FSPECIAL_1, 1, HG_KNOCKBACK_SCALING, 0);
set_hitbox_value(AT_FSPECIAL_1, 1, HG_BASE_HITPAUSE, 2);
set_hitbox_value(AT_FSPECIAL_1, 1, HG_HITPAUSE_SCALING, 0);
set_hitbox_value(AT_FSPECIAL_1, 1, HG_VISUAL_EFFECT, 1);
set_hitbox_value(AT_FSPECIAL_1, 1, HG_IGNORES_PROJECTILES, 1);

//slash
set_hitbox_value(AT_FSPECIAL_1, 2, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_FSPECIAL_1, 2, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_FSPECIAL_1, 2, HG_WINDOW, 10);
set_hitbox_value(AT_FSPECIAL_1, 2, HG_LIFETIME, 3);
set_hitbox_value(AT_FSPECIAL_1, 2, HG_HITBOX_X, 30);
set_hitbox_value(AT_FSPECIAL_1, 2, HG_HITBOX_Y, -25);
set_hitbox_value(AT_FSPECIAL_1, 2, HG_WIDTH, 90);
set_hitbox_value(AT_FSPECIAL_1, 2, HG_HEIGHT, 90);
set_hitbox_value(AT_FSPECIAL_1, 2, HG_SHAPE, 0);
set_hitbox_value(AT_FSPECIAL_1, 2, HG_PRIORITY, 2);
set_hitbox_value(AT_FSPECIAL_1, 2, HG_DAMAGE, 12);
set_hitbox_value(AT_FSPECIAL_1, 2, HG_ANGLE, 45);
set_hitbox_value(AT_FSPECIAL_1, 2, HG_BASE_KNOCKBACK, 8);
set_hitbox_value(AT_FSPECIAL_1, 2, HG_KNOCKBACK_SCALING, 0.9);
set_hitbox_value(AT_FSPECIAL_1, 2, HG_BASE_HITPAUSE, 12);
set_hitbox_value(AT_FSPECIAL_1, 2, HG_HITPAUSE_SCALING, 0.8);
set_hitbox_value(AT_FSPECIAL_1, 2, HG_VISUAL_EFFECT, 304);
set_hitbox_value(AT_FSPECIAL_1, 2, HG_HIT_SFX, sound_get("sfx_swordheavy"));