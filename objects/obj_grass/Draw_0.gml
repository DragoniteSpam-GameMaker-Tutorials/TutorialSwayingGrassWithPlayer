//draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, #666666, 1);

var time = current_time / 1000;
var time_offset = 6 * cos(time * 2 + x / 50 + y / 50)
    + player_offset * player_offset_direction* sin((time - player_offset_time) * 8);

var uvs = sprite_get_uvs(sprite_index, image_index);

var crop_left = uvs[4] * image_xscale;
var crop_top = uvs[5] * image_yscale;
var crop_right = sprite_width - (uvs[6] * sprite_width) - crop_left;
var crop_bottom = sprite_height - (uvs[7] * sprite_height) - crop_top;

var x1 = x - sprite_xoffset + time_offset                       + crop_left;
var y1 = y - sprite_yoffset                                     + crop_top;

var x2 = x - sprite_xoffset + sprite_width + time_offset        - crop_right;
var y2 = y - sprite_yoffset                                     + crop_top;

var x3 = x - sprite_xoffset + sprite_width                      - crop_right;
var y3 = y - sprite_yoffset + sprite_height                     - crop_bottom;

var x4 = x - sprite_xoffset                                     + crop_left;
var y4 = y - sprite_yoffset + sprite_height                     - crop_bottom;

draw_sprite_pos(sprite_index, image_index, x1, y1, x2, y2, x3, y3, x4, y4, 1);