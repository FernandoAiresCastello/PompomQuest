var dt = delta_time / 1000000.0;

var dx = keyboard_check(vk_right) - keyboard_check(vk_left);
var dy = keyboard_check(vk_down) - keyboard_check(vk_up);

// Normalize direction
var len = point_distance(0, 0, dx, dy);

if (len > 0) {
    dx /= len;
    dy /= len;
}

// Accelerate or decelerate
if (len > 0) {
    vx += dx * acceleration * dt;
    vy += dy * acceleration * dt;
}
else {
    var my_speed = point_distance(0, 0, vx, vy);
    var new_speed = max(0, my_speed - friction * dt);

    if (my_speed > 0) {
        vx *= new_speed / my_speed;
        vy *= new_speed / my_speed;
    }
}

// Limit maximum velocity
var my_speed = point_distance(0, 0, vx, vy);

if (my_speed > move_speed) {
    vx *= move_speed / my_speed;
    vy *= move_speed / my_speed;
}

// Apply horizontal movement
var next_x = x + vx * dt;

if (!place_meeting(next_x, y, obj_tree)) {
    x = next_x;
}
else {
    vx = 0;
}

// Apply vertical movement
var next_y = y + vy * dt;

if (!place_meeting(x, next_y, obj_tree)) {
    y = next_y;
}
else {
    vy = 0;
}

// Clamp movement inside room
var hw = sprite_get_width(sprite_index) * 0.5;
var hh = sprite_get_height(sprite_index) * 0.5;

x = clamp(x, hw, room_width - hw);
y = clamp(y, hh, room_height - hh);
