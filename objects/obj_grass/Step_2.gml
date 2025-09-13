event_inherited();

if (place_meeting(x, y, obj_player)) {
    if (obj_player.x != obj_player.xprevious || obj_player.y != obj_player.yprevious) {
        if (player_offset < 1) {
            player_offset = 16;
            player_offset_time = current_time / 1000;
            // if the player is running to the left, the grass should be pushed to the left
            if (obj_player.x < obj_player.xprevious) {
                player_offset_direction = -1;
            // if the player is running to the right, the grass should be pushed to the right
            } else if (obj_player.x > obj_player.xprevious) {
                player_offset_direction = 1;
            // if the player is running up or down, not side to side, the grass should be
            // pushed away from the player
            } else {
                if (x < obj_player.x) {
                    player_offset_direction = -1;
                } else {
                    player_offset_direction = 1;
                }
            }
        }
    }
}

player_offset -= 0.1;
if (player_offset < 0) {
    player_offset = 0;
}