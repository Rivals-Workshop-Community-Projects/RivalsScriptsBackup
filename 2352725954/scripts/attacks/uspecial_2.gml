set_attack_value(AT_USPECIAL_2, AG_CATEGORY, 2);
set_attack_value(AT_USPECIAL_2, AG_SPRITE, sprite_get("uspecial_2"));
set_attack_value(AT_USPECIAL_2, AG_NUM_WINDOWS, 5);
set_attack_value(AT_USPECIAL_2, AG_OFF_LEDGE, 1);
set_attack_value(AT_USPECIAL_2, AG_USES_CUSTOM_GRAVITY, 1);
set_attack_value(AT_USPECIAL_2, AG_HURTBOX_SPRITE, sprite_get("uspecial_2_hurt"));

//startup
set_window_value(AT_USPECIAL_2, 1, AG_WINDOW_TYPE, 0);
set_window_value(AT_USPECIAL_2, 1, AG_WINDOW_LENGTH, 14);
set_window_value(AT_USPECIAL_2, 1, AG_WINDOW_ANIM_FRAMES, 3);
set_window_value(AT_USPECIAL_2, 1, AG_WINDOW_HAS_SFX, 1);
set_window_value(AT_USPECIAL_2, 1, AG_WINDOW_SFX, sound_get("sfx_uspec2_start"));
set_window_value(AT_USPECIAL_2, 1, AG_WINDOW_SFX_FRAME, 10);
set_window_value(AT_USPECIAL_2, 1, AG_WINDOW_CUSTOM_GRAVITY, 1);

//init dash
set_window_value(AT_USPECIAL_2, 2, AG_WINDOW_TYPE, 0);
set_window_value(AT_USPECIAL_2, 2, AG_WINDOW_LENGTH, 2);
set_window_value(AT_USPECIAL_2, 2, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(AT_USPECIAL_2, 2, AG_WINDOW_ANIM_FRAME_START, 3);
set_window_value(AT_USPECIAL_2, 2, AG_WINDOW_HSPEED, 0);
set_window_value(AT_USPECIAL_2, 2, AG_WINDOW_HSPEED_TYPE, 1);
set_window_value(AT_USPECIAL_2, 2, AG_WINDOW_VSPEED, 0);
set_window_value(AT_USPECIAL_2, 2, AG_WINDOW_VSPEED_TYPE, 1);
set_window_value(AT_USPECIAL_2, 2, AG_WINDOW_HAS_CUSTOM_FRICTION, 1);
set_window_value(AT_USPECIAL_2, 2, AG_WINDOW_CUSTOM_AIR_FRICTION, 0);
set_window_value(AT_USPECIAL_2, 2, AG_WINDOW_CUSTOM_GROUND_FRICTION, 0);
set_window_value(AT_USPECIAL_2, 2, AG_WINDOW_CUSTOM_GRAVITY, 0);

//hits
set_window_value(AT_USPECIAL_2, 3, AG_WINDOW_TYPE, 0);
set_window_value(AT_USPECIAL_2, 3, AG_WINDOW_LENGTH, 18);
set_window_value(AT_USPECIAL_2, 3, AG_WINDOW_ANIM_FRAMES, 6);
set_window_value(AT_USPECIAL_2, 3, AG_WINDOW_ANIM_FRAME_START, 4);
set_window_value(AT_USPECIAL_2, 3, AG_WINDOW_HSPEED, 0);
set_window_value(AT_USPECIAL_2, 3, AG_WINDOW_HSPEED_TYPE, 1);
set_window_value(AT_USPECIAL_2, 3, AG_WINDOW_VSPEED, 0);
set_window_value(AT_USPECIAL_2, 3, AG_WINDOW_VSPEED_TYPE, 1);
set_window_value(AT_USPECIAL_2, 3, AG_WINDOW_HAS_CUSTOM_FRICTION, 1);
set_window_value(AT_USPECIAL_2, 3, AG_WINDOW_CUSTOM_AIR_FRICTION, 0);
set_window_value(AT_USPECIAL_2, 3, AG_WINDOW_CUSTOM_GROUND_FRICTION, 0);
set_window_value(AT_USPECIAL_2, 3, AG_WINDOW_CUSTOM_GRAVITY, 0);

//endlag 1
set_window_value(AT_USPECIAL_2, 4, AG_WINDOW_TYPE, 0);
set_window_value(AT_USPECIAL_2, 4, AG_WINDOW_LENGTH, 16);
set_window_value(AT_USPECIAL_2, 4, AG_WINDOW_ANIM_FRAMES, 4);
set_window_value(AT_USPECIAL_2, 4, AG_WINDOW_ANIM_FRAME_START, 10);
set_window_value(AT_USPECIAL_2, 4, AG_WINDOW_HAS_CUSTOM_FRICTION, 1);
set_window_value(AT_USPECIAL_2, 4, AG_WINDOW_CUSTOM_AIR_FRICTION, 0.2);
set_window_value(AT_USPECIAL_2, 4, AG_WINDOW_CUSTOM_GROUND_FRICTION, 0.5);
set_window_value(AT_USPECIAL_2, 4, AG_WINDOW_CUSTOM_GRAVITY, 0.6);

//endlag 2
set_window_value(AT_USPECIAL_2, 5, AG_WINDOW_TYPE, 7);
set_window_value(AT_USPECIAL_2, 5, AG_WINDOW_LENGTH, 10);
set_window_value(AT_USPECIAL_2, 5, AG_WINDOW_ANIM_FRAMES, 2);
set_window_value(AT_USPECIAL_2, 5, AG_WINDOW_ANIM_FRAME_START, 14);
set_window_value(AT_USPECIAL_2, 5, AG_WINDOW_CUSTOM_GRAVITY, 1);


set_num_hitboxes(AT_USPECIAL_2, 8);

//Multihit
set_hitbox_value(AT_USPECIAL_2, 1, HG_HITBOX_GROUP, 1);
set_hitbox_value(AT_USPECIAL_2, 1, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_USPECIAL_2, 1, HG_WINDOW, 3);
set_hitbox_value(AT_USPECIAL_2, 1, HG_LIFETIME, 2);
set_hitbox_value(AT_USPECIAL_2, 1, HG_HITBOX_X, 56);
set_hitbox_value(AT_USPECIAL_2, 1, HG_HITBOX_Y, -20);
set_hitbox_value(AT_USPECIAL_2, 1, HG_WIDTH, 85);
set_hitbox_value(AT_USPECIAL_2, 1, HG_HEIGHT, 85);
set_hitbox_value(AT_USPECIAL_2, 1, HG_PRIORITY, 1);
set_hitbox_value(AT_USPECIAL_2, 1, HG_DAMAGE, 2);
set_hitbox_value(AT_USPECIAL_2, 1, HG_ANGLE, 70);
set_hitbox_value(AT_USPECIAL_2, 1, HG_ANGLE_FLIPPER, 10);
set_hitbox_value(AT_USPECIAL_2, 1, HG_BASE_KNOCKBACK, 7);
set_hitbox_value(AT_USPECIAL_2, 1, HG_KNOCKBACK_SCALING, 0);
set_hitbox_value(AT_USPECIAL_2, 1, HG_BASE_HITPAUSE, 2);
set_hitbox_value(AT_USPECIAL_2, 1, HG_HITPAUSE_SCALING, 0);
set_hitbox_value(AT_USPECIAL_2, 1, HG_VISUAL_EFFECT, 303);
set_hitbox_value(AT_USPECIAL_2, 1, HG_HIT_SFX, sound_get("sfx_swordlight"));
set_hitbox_value(AT_USPECIAL_2, 1, HG_HITSTUN_MULTIPLIER, 0.7);
set_hitbox_value(AT_USPECIAL_2, 1, HG_TECHABLE, 3);

set_hitbox_value(AT_USPECIAL_2, 2, HG_PARENT_HITBOX, 1);
set_hitbox_value(AT_USPECIAL_2, 2, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_USPECIAL_2, 2, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_USPECIAL_2, 2, HG_WINDOW, 3);
set_hitbox_value(AT_USPECIAL_2, 2, HG_WINDOW_CREATION_FRAME, 3);
set_hitbox_value(AT_USPECIAL_2, 2, HG_LIFETIME, 2);
set_hitbox_value(AT_USPECIAL_2, 2, HG_HITBOX_X, 56);
set_hitbox_value(AT_USPECIAL_2, 2, HG_HITBOX_Y, -20);

set_hitbox_value(AT_USPECIAL_2, 3, HG_PARENT_HITBOX, 1);
set_hitbox_value(AT_USPECIAL_2, 3, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_USPECIAL_2, 3, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_USPECIAL_2, 3, HG_WINDOW, 3);
set_hitbox_value(AT_USPECIAL_2, 3, HG_WINDOW_CREATION_FRAME, 6);
set_hitbox_value(AT_USPECIAL_2, 3, HG_LIFETIME, 2);
set_hitbox_value(AT_USPECIAL_2, 3, HG_HITBOX_X, 56);
set_hitbox_value(AT_USPECIAL_2, 3, HG_HITBOX_Y, -20);

set_hitbox_value(AT_USPECIAL_2, 4, HG_PARENT_HITBOX, 1);
set_hitbox_value(AT_USPECIAL_2, 4, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_USPECIAL_2, 4, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_USPECIAL_2, 4, HG_WINDOW, 3);
set_hitbox_value(AT_USPECIAL_2, 4, HG_WINDOW_CREATION_FRAME, 9);
set_hitbox_value(AT_USPECIAL_2, 4, HG_LIFETIME, 2);
set_hitbox_value(AT_USPECIAL_2, 4, HG_HITBOX_X, 56);
set_hitbox_value(AT_USPECIAL_2, 4, HG_HITBOX_Y, -20);

set_hitbox_value(AT_USPECIAL_2, 5, HG_PARENT_HITBOX, 1);
set_hitbox_value(AT_USPECIAL_2, 5, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_USPECIAL_2, 5, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_USPECIAL_2, 5, HG_WINDOW, 3);
set_hitbox_value(AT_USPECIAL_2, 5, HG_WINDOW_CREATION_FRAME, 12);
set_hitbox_value(AT_USPECIAL_2, 5, HG_LIFETIME, 2);
set_hitbox_value(AT_USPECIAL_2, 5, HG_HITBOX_X, 56);
set_hitbox_value(AT_USPECIAL_2, 5, HG_HITBOX_Y, -20);

set_hitbox_value(AT_USPECIAL_2, 6, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_USPECIAL_2, 6, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_USPECIAL_2, 6, HG_WINDOW, 3);
set_hitbox_value(AT_USPECIAL_2, 6, HG_WINDOW_CREATION_FRAME, 15);
set_hitbox_value(AT_USPECIAL_2, 6, HG_LIFETIME, 3);
set_hitbox_value(AT_USPECIAL_2, 6, HG_HITBOX_X, 56);
set_hitbox_value(AT_USPECIAL_2, 6, HG_HITBOX_Y, -20);
set_hitbox_value(AT_USPECIAL_2, 6, HG_WIDTH, 95);
set_hitbox_value(AT_USPECIAL_2, 6, HG_HEIGHT, 95);
set_hitbox_value(AT_USPECIAL_2, 6, HG_PRIORITY, 1);
set_hitbox_value(AT_USPECIAL_2, 6, HG_DAMAGE, 4);
set_hitbox_value(AT_USPECIAL_2, 6, HG_ANGLE, 45);
set_hitbox_value(AT_USPECIAL_2, 6, HG_ANGLE_FLIPPER, 6);
set_hitbox_value(AT_USPECIAL_2, 6, HG_BASE_KNOCKBACK, 7);
set_hitbox_value(AT_USPECIAL_2, 6, HG_KNOCKBACK_SCALING, 0.4);
set_hitbox_value(AT_USPECIAL_2, 6, HG_BASE_HITPAUSE, 7);
set_hitbox_value(AT_USPECIAL_2, 6, HG_HITPAUSE_SCALING, 0.7);
set_hitbox_value(AT_USPECIAL_2, 6, HG_VISUAL_EFFECT, 302);
set_hitbox_value(AT_USPECIAL_2, 6, HG_HIT_SFX, sound_get("sfx_swordheavy"));

//early scoop
set_hitbox_value(AT_USPECIAL_2, 7, HG_HITBOX_GROUP, 1);
set_hitbox_value(AT_USPECIAL_2, 7, HG_HITBOX_TYPE, 1);
set_hitbox_value(AT_USPECIAL_2, 7, HG_WINDOW, 3);
set_hitbox_value(AT_USPECIAL_2, 7, HG_LIFETIME, 2);
set_hitbox_value(AT_USPECIAL_2, 7, HG_HITBOX_X, 0);
set_hitbox_value(AT_USPECIAL_2, 7, HG_HITBOX_Y, -20);
set_hitbox_value(AT_USPECIAL_2, 7, HG_WIDTH, 65);
set_hitbox_value(AT_USPECIAL_2, 7, HG_HEIGHT, 65);
set_hitbox_value(AT_USPECIAL_2, 7, HG_PRIORITY, 1);
set_hitbox_value(AT_USPECIAL_2, 7, HG_DAMAGE, 2);
set_hitbox_value(AT_USPECIAL_2, 7, HG_ANGLE, 70);
set_hitbox_value(AT_USPECIAL_2, 7, HG_ANGLE_FLIPPER, 10);
set_hitbox_value(AT_USPECIAL_2, 7, HG_BASE_KNOCKBACK, 7);
set_hitbox_value(AT_USPECIAL_2, 7, HG_KNOCKBACK_SCALING, 0);
set_hitbox_value(AT_USPECIAL_2, 7, HG_BASE_HITPAUSE, 2);
set_hitbox_value(AT_USPECIAL_2, 7, HG_HITPAUSE_SCALING, 0);
set_hitbox_value(AT_USPECIAL_2, 7, HG_VISUAL_EFFECT, 303);
set_hitbox_value(AT_USPECIAL_2, 7, HG_HIT_SFX, sound_get("sfx_swordlight"));
set_hitbox_value(AT_USPECIAL_2, 7, HG_HITSTUN_MULTIPLIER, 0.7);
set_hitbox_value(AT_USPECIAL_2, 7, HG_TECHABLE, 3);

//finisher hitbox when bonking the ground
set_hitbox_value(AT_USPECIAL_2, 8, HG_HITBOX_TYPE, 2);
set_hitbox_value(AT_USPECIAL_2, 8, HG_HITBOX_GROUP, -1);
set_hitbox_value(AT_USPECIAL_2, 8, HG_WINDOW, 10);
set_hitbox_value(AT_USPECIAL_2, 8, HG_LIFETIME, 2);
set_hitbox_value(AT_USPECIAL_2, 8, HG_HITBOX_X, 0);
set_hitbox_value(AT_USPECIAL_2, 8, HG_HITBOX_Y, 0);
set_hitbox_value(AT_USPECIAL_2, 8, HG_SHAPE, 0);
set_hitbox_value(AT_USPECIAL_2, 8, HG_WIDTH, 100);
set_hitbox_value(AT_USPECIAL_2, 8, HG_HEIGHT, 100);
set_hitbox_value(AT_USPECIAL_2, 8, HG_PRIORITY, 3);
set_hitbox_value(AT_USPECIAL_2, 8, HG_DAMAGE, 4);
set_hitbox_value(AT_USPECIAL_2, 8, HG_ANGLE, 45);
set_hitbox_value(AT_USPECIAL_2, 8, HG_ANGLE_FLIPPER, 6);
set_hitbox_value(AT_USPECIAL_2, 8, HG_BASE_KNOCKBACK, 7);
set_hitbox_value(AT_USPECIAL_2, 8, HG_KNOCKBACK_SCALING, 0.4);
set_hitbox_value(AT_USPECIAL_2, 8, HG_BASE_HITPAUSE, 7);
set_hitbox_value(AT_USPECIAL_2, 8, HG_HITPAUSE_SCALING, 0.7);
set_hitbox_value(AT_USPECIAL_2, 8, HG_VISUAL_EFFECT, 302);
set_hitbox_value(AT_USPECIAL_2, 8, HG_HIT_SFX, sound_get("sfx_swordmedium"));
set_hitbox_value(AT_USPECIAL_2, 8, HG_PROJECTILE_SPRITE, asset_get("empty_sprite"));
set_hitbox_value(AT_USPECIAL_2, 8, HG_PROJECTILE_DESTROY_EFFECT, 0);
set_hitbox_value(AT_USPECIAL_2, 8, HG_PROJECTILE_MASK, -1);
set_hitbox_value(AT_USPECIAL_2, 8, HG_PROJECTILE_IS_TRANSCENDENT, true);
set_hitbox_value(AT_USPECIAL_2, 8, HG_PROJECTILE_WALL_BEHAVIOR, 1);
set_hitbox_value(AT_USPECIAL_2, 8, HG_PROJECTILE_GROUND_BEHAVIOR, 1);
set_hitbox_value(AT_USPECIAL_2, 8, HG_PROJECTILE_ENEMY_BEHAVIOR, 1);
set_hitbox_value(AT_USPECIAL_2, 8, HG_PROJECTILE_PARRY_STUN, true);
set_hitbox_value(AT_USPECIAL_2, 8, HG_EXTENDED_PARRY_STUN, true);