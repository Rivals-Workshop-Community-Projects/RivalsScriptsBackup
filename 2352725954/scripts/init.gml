hurtbox_spr = sprite_get("aaa_hurtbox");
crouchbox_spr = sprite_get("aaa_crouchbox");
air_hurtbox_spr = -1;
hitstun_hurtbox_spr = -1;

char_height = 62;
idle_anim_speed = .1;
crouch_anim_speed = .1;
walk_anim_speed = .15;
dash_anim_speed = .25;
pratfall_anim_speed = .25;

walk_speed = 3;
walk_accel = 0.4;
walk_turn_time = 6;
initial_dash_time = 10;
initial_dash_speed = 7;
dash_speed = 6;
dash_turn_time = 15;
dash_turn_accel = 1.5;
dash_stop_time = 6;
dash_stop_percent = .35; //the value to multiply your hsp by when going into idle from dash or dashstop
ground_friction = .8;
moonwalk_accel = 1.4;

jump_start_time = 5;
jump_speed = 10;
short_hop_speed = 6;
djump_speed = 9;
leave_ground_max = 6; //the maximum hsp you can have when you go from grounded to aerial without jumping
max_jump_hsp = 6; //the maximum hsp you can have when jumping from the ground
air_max_speed = 4.5; //the maximum hsp you can accelerate to when in a normal aerial state
jump_change = 4.5; //maximum hsp when double jumping. If already going faster, it will not slow you down
air_accel = .25;
prat_fall_accel = 0.85; //multiplier of air_accel while in pratfall
air_friction = .05;
max_djumps = 1;
double_jump_time = 32; //the number of frames to play the djump animation. Can't be less than 31.
walljump_hsp = 6;
walljump_vsp = 8;
walljump_time = 32;
wall_frames = 1; //anim frames before you leave the wall
max_fall = 9; //maximum fall speed without fastfalling
fast_fall = 13; //fast fall speed
gravity_speed = .45;
hitstun_grav = .45;
knockback_adj = 1; //the multiplier to KB dealt to you. 1 = default, >1 = lighter, <1 = heavier

land_time = 4; //normal landing frames
prat_land_time = 15;
wave_land_time = 8;
wave_land_adj = 1.35; //the multiplier to your initial hsp when wavelanding. Usually greater than 1
wave_friction = .07; //grounded deceleration when wavelanding

//crouch animation frames
crouch_startup_frames = 1;
crouch_active_frames = 1;
crouch_recovery_frames = 1;

//parry animation frames
dodge_startup_frames = 1;
dodge_active_frames = 1;
dodge_recovery_frames = 4;

//tech animation frames
tech_active_frames = 4;
tech_recovery_frames = 1;

//tech roll animation frames
techroll_startup_frames = 2
techroll_active_frames = 2;
techroll_recovery_frames = 2;
techroll_speed = 10;

//airdodge animation frames
air_dodge_startup_frames = 1;
air_dodge_active_frames = 3;
air_dodge_recovery_frames = 3;
air_dodge_speed = 7.5;

//roll animation frames
roll_forward_startup_frames = 1;
roll_forward_active_frames = 4;
roll_forward_recovery_frames = 3;
roll_back_startup_frames = 1;
roll_back_active_frames = 4;
roll_back_recovery_frames = 3;
roll_forward_max = 9; //roll speed
roll_backward_max = 9;

land_sound = asset_get("sfx_land_med2");
landing_lag_sound = asset_get("sfx_med2");
waveland_sound = asset_get("sfx_waveland_zet");
jump_sound = asset_get("sfx_jumpground");
djump_sound = asset_get("sfx_jumpair");
air_dodge_sound = asset_get("sfx_quick_dodge");

//visual offsets for when you're in Ranno's bubble
bubble_x = 0;
bubble_y = 8;

small_sprites = 1;
mii_sword_playtest = false;
with (oTestPlayer) if("mii_sword_playtest" in self) mii_sword_playtest = true;

//Custom Variables
dtaunt = false;
dir_held = 0;
can_b_reverse = false;
spin_charge = 0;
chak_speed = 1;     //1 = fast, 0 = slow
chak_exists = false;
dir_counter = [0, 0]; //left is left, right is right
sscab_rehit = false;
bblade_charge = 0;
nspec_stall = true;
rslash_id = noone;
dspec_stall = true; //used for reversal slash and blade counter
gstab_charge = 0;
gstab_cancel = false;
uspec2_angle = 0;
fspec1_timer = 0;
has_fspec1 = true;

vfx_shuriken = hit_fx_create( sprite_get( "nspec2_vfx2" ), 9 );
vfx_gstab_sparkle = hit_fx_create( sprite_get( "fspec2_vfx" ), 12 );
vfx_rslash = hit_fx_create( sprite_get( "dspec2_vfx" ), 6 );

if(get_training_cpu_action() == CPU_FIGHT){
    practice = false;               //whether or not you're in training mode
}else{
    practice = true;
}

var col = get_player_color(player);
if ((col >= 3 && col <= 9) || col == 11 || col == 12){
    hud_menu = sprite_get("hud_menu2");     //Some alts use a different menu to get different color schemes
    dust_shade = 1;
    hit_shade = 1;
}else{
    hud_menu = sprite_get("hud_menu");
    dust_shade = 0;
    hit_shade = 0;
}

//menu variables
specialnums = [0, 2, 2, 2];         //add 1 to each number for the special number, i.e. 0211 = specs 1322
menu_open = false;
menu_confirm = true;
menu_close = false;                 //used to reset all variables at once when the menu is closed
close_timer = -1;                   //used for menu vfx when closing

menu_timer = -1;

menu_dir = -1;                      //returns 0 for up, 1 for right, 2 for down, and -1 for left and idle
prev_dir = -1;                      //used for input lockout so you pressing a direction once doesn't register every frame
active_col = 0;                     //used for player selection
for(var i = 0; i <= 3; i++){
    for(var j = 0; j <= 2; j++){
        specs_chosen[i, j] = true;  //determines what icons are drawn on the menu
    }
}

//SPECIAL SYNCED_VAR CODE BY SUPERSONIC-----------------------------------------
var tmp_specials = get_synced_var(player);
//account for random
if(tmp_specials < 85){
    specialnums[0] = 0;
    specialnums[1] = 2;
    specialnums[2] = 1;
    specialnums[3] = 1;
}else{
    //read specials from synced var
    for (var i = 0; i <= 3; i++) {
        var shift = (i*2);
        //print(`${i} = ${tmp_specials >> shift & 3}`); //whee debug print
        specialnums[i] = tmp_specials >> shift & 3;
        specialnums[i]--;
    }
}

//Special Names
AT_NSPECIAL_1 = AT_NSPECIAL;
AT_NSPECIAL_3 = AT_NSPECIAL_AIR;
AT_FSPECIAL_1 = AT_FSPECIAL;
AT_FSPECIAL_3 = AT_FSPECIAL_AIR;
AT_USPECIAL_1 = AT_USPECIAL;
AT_USPECIAL_3 = AT_USPECIAL_GROUND;
AT_DSPECIAL_1 = AT_DSPECIAL;
AT_DSPECIAL_3 = AT_DSPECIAL_AIR;