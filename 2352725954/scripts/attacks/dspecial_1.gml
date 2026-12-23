set_attack_value(AT_DSPECIAL_1, AG_CATEGORY, 2);
set_attack_value(AT_DSPECIAL_1, AG_SPRITE, sprite_get("dspecial_1"));
set_attack_value(AT_DSPECIAL_1, AG_AIR_SPRITE, sprite_get("dspecial_1_air"));
set_attack_value(AT_DSPECIAL_1, AG_NUM_WINDOWS, 3);
set_attack_value(AT_DSPECIAL_1, AG_HURTBOX_SPRITE, sprite_get("dspecial_1_hurt"));
set_attack_value(AT_DSPECIAL_1, AG_HURTBOX_AIR_SPRITE, sprite_get("dspecial_1_air_hurt"));
set_attack_value(AT_DSPECIAL_1, AG_USES_CUSTOM_GRAVITY, true);

//counter
set_window_value(AT_DSPECIAL_1, 1, AG_WINDOW_LENGTH, 4);
set_window_value(AT_DSPECIAL_1, 1, AG_WINDOW_ANIM_FRAMES, 2);
set_window_value(AT_DSPECIAL_1, 1, AG_WINDOW_HAS_SFX, 1);
set_window_value(AT_DSPECIAL_1, 1, AG_WINDOW_SFX, sound_get("sfx_dspec1counter"));
set_window_value(AT_DSPECIAL_1, 1, AG_WINDOW_SFX_FRAME, 3);
set_window_value(AT_DSPECIAL_1, 1, AG_WINDOW_CUSTOM_GRAVITY, 1);

set_window_value(AT_DSPECIAL_1, 2, AG_WINDOW_LENGTH, 20);
set_window_value(AT_DSPECIAL_1, 2, AG_WINDOW_ANIM_FRAMES, 4);
set_window_value(AT_DSPECIAL_1, 2, AG_WINDOW_ANIM_FRAME_START, 2);
set_window_value(AT_DSPECIAL_1, 2, AG_WINDOW_HAS_CUSTOM_FRICTION, 1);
set_window_value(AT_DSPECIAL_1, 2, AG_WINDOW_CUSTOM_GROUND_FRICTION, 0.8);
set_window_value(AT_DSPECIAL_1, 2, AG_WINDOW_CUSTOM_AIR_FRICTION, 0.15);
set_window_value(AT_DSPECIAL_1, 2, AG_WINDOW_CUSTOM_GRAVITY, 1);

set_window_value(AT_DSPECIAL_1, 3, AG_WINDOW_LENGTH, 25);
set_window_value(AT_DSPECIAL_1, 3, AG_WINDOW_ANIM_FRAMES, 4);
set_window_value(AT_DSPECIAL_1, 3, AG_WINDOW_ANIM_FRAME_START, 6);
set_window_value(AT_DSPECIAL_1, 3, AG_WINDOW_HAS_CUSTOM_FRICTION, 1);
set_window_value(AT_DSPECIAL_1, 3, AG_WINDOW_CUSTOM_GROUND_FRICTION, 0.8);
set_window_value(AT_DSPECIAL_1, 3, AG_WINDOW_CUSTOM_AIR_FRICTION, 0.15);
set_window_value(AT_DSPECIAL_1, 3, AG_WINDOW_CUSTOM_GRAVITY, 1);

//triggered
set_window_value(AT_DSPECIAL_1, 4, AG_WINDOW_LENGTH, 20);
set_window_value(AT_DSPECIAL_1, 4, AG_WINDOW_ANIM_FRAMES, 5);
set_window_value(AT_DSPECIAL_1, 4, AG_WINDOW_ANIM_FRAME_START, 10);
set_window_value(AT_DSPECIAL_1, 4, AG_WINDOW_HAS_SFX, 1);
set_window_value(AT_DSPECIAL_1, 4, AG_WINDOW_SFX, asset_get("sfx_ori_stomp_spin"));
set_window_value(AT_DSPECIAL_1, 4, AG_WINDOW_SFX_FRAME, 8);
set_window_value(AT_DSPECIAL_1, 4, AG_WINDOW_HAS_CUSTOM_FRICTION, 1);
set_window_value(AT_DSPECIAL_1, 4, AG_WINDOW_CUSTOM_GROUND_FRICTION, 0);
set_window_value(AT_DSPECIAL_1, 4, AG_WINDOW_CUSTOM_AIR_FRICTION, 0.05);
set_window_value(AT_DSPECIAL_1, 4, AG_WINDOW_CUSTOM_GRAVITY, 0);

set_window_value(AT_DSPECIAL_1, 5, AG_WINDOW_LENGTH, 4);
set_window_value(AT_DSPECIAL_1, 5, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(AT_DSPECIAL_1, 5, AG_WINDOW_ANIM_FRAME_START, 15);
set_window_value(AT_DSPECIAL_1, 5, AG_WINDOW_HAS_CUSTOM_FRICTION, 1);
set_window_value(AT_DSPECIAL_1, 5, AG_WINDOW_CUSTOM_GROUND_FRICTION, 0.8);
set_window_value(AT_DSPECIAL_1, 5, AG_WINDOW_CUSTOM_AIR_FRICTION, 0.05);
set_window_value(AT_DSPECIAL_1, 5, AG_WINDOW_CUSTOM_GRAVITY, 0);

set_window_value(AT_DSPECIAL_1, 6, AG_WINDOW_LENGTH, 25);
set_window_value(AT_DSPECIAL_1, 6, AG_WINDOW_ANIM_FRAMES, 8);
set_window_value(AT_DSPECIAL_1, 6, AG_WINDOW_ANIM_FRAME_START, 16);
set_window_value(AT_DSPECIAL_1, 6, AG_WINDOW_HAS_CUSTOM_FRICTION, 1);
set_window_value(AT_DSPECIAL_1, 6, AG_WINDOW_CUSTOM_GROUND_FRICTION, 0.8);
set_window_value(AT_DSPECIAL_1, 6, AG_WINDOW_CUSTOM_AIR_FRICTION, 0.05);
set_window_value(AT_DSPECIAL_1, 6, AG_WINDOW_CUSTOM_GRAVITY, 0.25);

set_num_hitboxes(AT_DSPECIAL_1, 1);

set_hitbox_value(AT_DSPECIAL_1, 1, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_DSPECIAL_1, 1, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_DSPECIAL_1, 1, HG_WINDOW, 5);
set_hitbox_value(AT_DSPECIAL_1, 1, HG_LIFETIME, 3);
set_hitbox_value(AT_DSPECIAL_1, 1, HG_HITBOX_X, 55);
set_hitbox_value(AT_DSPECIAL_1, 1, HG_HITBOX_Y, -45);
set_hitbox_value(AT_DSPECIAL_1, 1, HG_WIDTH, 90);
set_hitbox_value(AT_DSPECIAL_1, 1, HG_HEIGHT, 100);
set_hitbox_value(AT_DSPECIAL_1, 1, HG_PRIORITY, 1);
set_hitbox_value(AT_DSPECIAL_1, 1, HG_DAMAGE, 8);
set_hitbox_value(AT_DSPECIAL_1, 1, HG_ANGLE, 75);
set_hitbox_value(AT_DSPECIAL_1, 1, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_DSPECIAL_1, 1, HG_BASE_KNOCKBACK, 8);
set_hitbox_value(AT_DSPECIAL_1, 1, HG_KNOCKBACK_SCALING, 0.4);
set_hitbox_value(AT_DSPECIAL_1, 1, HG_BASE_HITPAUSE, 12);
set_hitbox_value(AT_DSPECIAL_1, 1, HG_HITPAUSE_SCALING, 0.6);
set_hitbox_value(AT_DSPECIAL_1, 1, HG_VISUAL_EFFECT, 304);
set_hitbox_value(AT_DSPECIAL_1, 1, HG_HIT_SFX, sound_get("sfx_swordheavy"));