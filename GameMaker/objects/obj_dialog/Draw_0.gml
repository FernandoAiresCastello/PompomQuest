depth = -200
draw_set_font(fon_main)
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

max_width = 400

// shadow
draw_set_alpha(0.5);
draw_set_colour(c_black)
draw_text_ext(x + 2, y + 2, text, -1, max_width)
// actual text
draw_set_alpha(1.0);
draw_set_colour(c_white)
draw_text_ext(x, y, text, -1, max_width)
