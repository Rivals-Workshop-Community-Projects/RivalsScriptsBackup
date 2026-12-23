//post_draw is drawn in front of the character

if(attack == AT_NSPECIAL_1){
    if(sprite_index == sprite_get("nspecial_1") && image_index < 9){
        draw_sprite_ext(sprite_get("nspec1_swoosh"), image_index, x, y, spr_dir, 1, 0, c_white, 1);
    }
}else if(attack == AT_USPECIAL_2 && sprite_index == sprite_get("uspecial_2") && image_index > 2 && image_index < 14){
	shader_start();
	draw_sprite_ext(sprite_get("uspecial_2_cutout"), image_index-3, x, y-20, (1+small_sprites)*spr_dir, (1+small_sprites), uspec2_angle * spr_dir, c_white, 1 );
	shader_end();
}

with (pHitBox){
    if (orig_player == other.player && attack == AT_NSPECIAL && hbox_num == 1) {
        draw_sprite_ext(sprite, draw_timer, x, y, flipped, 1, 0, c_white, 1);
    }
}

/*if(move_cooldown[AT_FSPECIAL_3] > 0){
	draw_sprite_ext(sprite_get("arrow_cd"), 0, x - 7, y - char_height - hud_offset - 28, 2, 2, 0, c_white, 1 );
}*/