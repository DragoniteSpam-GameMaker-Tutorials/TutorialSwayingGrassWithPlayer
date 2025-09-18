player_offset = 0;
player_offset_time = 0;
player_offset_direction = 0;

uvs = sprite_get_uvs(sprite_index, image_index);

crop_left = uvs[4] * image_xscale;
crop_top = uvs[5] * image_yscale;
crop_right = sprite_width - (uvs[6] * sprite_width) - crop_left;
crop_bottom = sprite_height - (uvs[7] * sprite_height) - crop_top;

x1 = x - sprite_xoffset +                                   + crop_left;
y1 = y - sprite_yoffset                                     + crop_top;

x2 = x - sprite_xoffset + sprite_width +                    - crop_right;
y2 = y - sprite_yoffset                                     + crop_top;

x3 = x - sprite_xoffset + sprite_width                      - crop_right;
y3 = y - sprite_yoffset + sprite_height                     - crop_bottom;

x4 = x - sprite_xoffset                                     + crop_left;
y4 = y - sprite_yoffset + sprite_height                     - crop_bottom;

position_hash = x / 50 + y / 50;

depth = -y;