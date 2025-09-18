var dx = 0, dy = 0;

running = false;

if (casting_frame == 0) {
    if (keyboard_check(vk_left) || keyboard_check(ord("A"))) {
        dx = -1;
    }
    if (keyboard_check(vk_right) || keyboard_check(ord("D"))) {
        dx = 1;
    }
    if (keyboard_check(vk_up) || keyboard_check(ord("W"))) {
        dy = -1;
    }
    if (keyboard_check(vk_down) || keyboard_check(ord("S"))) {
        dy = 1;
    }
    if (keyboard_check(ord("C"))) {
        casting_frame = sprite_get_number(spr_duckling_cast) / 4;
    }
    
    if (dx != 0 || dy != 0) {
        var mag = point_distance(0, 0, dx, dy);
        if (keyboard_check(vk_shift)) {
            running = true;
            mag /= 1.5;
        }
        dx /= mag;
        dy /= mag;
        anim_frame = (anim_frame + 0.125) % 4;
        anim_dir = point_direction(0, 0, dx, dy) / 90;
    } else {
        anim_frame = 0;
    }
    
    x += dx * 2;
    y += dy * 2;
} else {
    casting_frame = max(0, casting_frame - 0.25);
}

if (x != xprevious || y != yprevious) {
    var grass_hits = ds_list_create();
    var count = instance_place_list(x, y, obj_grass, grass_hits, false);
    
    for (var i = 0; i < count; i++) {
        var grass = grass_hits[| i];
        if (grass.player_offset < 1) {
            grass.player_offset = 16;
            grass.player_offset_time = current_time / 1000;
            // if the player is running to the left, the grass should be pushed to the left
            if (obj_player.x < obj_player.xprevious) {
                grass.player_offset_direction = -1;
            // if the player is running to the right, the grass should be pushed to the right
            } else if (obj_player.x > obj_player.xprevious) {
                grass.player_offset_direction = 1;
            // if the player is running up or down, not side to side, the grass should be
            // pushed away from the player
            } else {
                if (x < obj_player.x) {
                    grass.player_offset_direction = -1;
                } else {
                    grass.player_offset_direction = 1;
                }
            }
        }
    }
    
    ds_list_destroy(grass_hits);
}