depth = -200
draw_set_font(fon_main)
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var max_width = 400
var padding = 12;

// Calculate text dimensions
var text_width = min(string_width(text), max_width);
var text_height = string_height_ext(text, -1, max_width);

// Calculate rectangle dimensions
var box_width = text_width + padding * 2;
var box_height = text_height + padding * 2;

// Center rectangle around x, y
var x1 = x - box_width / 2;
var y1 = y - box_height / 2;
var x2 = x + box_width / 2;
var y2 = y + box_height / 2;

// Draw background
draw_set_color(make_colour_rgb(200,200,200));
draw_rectangle(x1, y1, x2, y2, false);

// Draw border
draw_set_color(c_black);
draw_rectangle(x1, y1, x2, y2, true);

// Draw text
draw_set_color(c_black);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text_ext(x, y, text, 20, max_width);
