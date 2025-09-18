var time = current_time / 1000;
var time_offset = 6 * cos(time * 2 + position_hash)
    + player_offset * player_offset_direction * sin((time - player_offset_time) * 8);

draw_sprite_pos(
    sprite_index,
    image_index,
    x1 + time_offset,
    y1,
    x2 + time_offset,
    y2,
    x3,
    y3,
    x4,
    y4,
    1
);