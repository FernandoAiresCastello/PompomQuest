var player = instance_find(obj_player, 0)
var pompom_count = instance_number(obj_pompom)
var final_label = ""

if (player.pompoms_met == pompom_count)
	final_label = "  Talk to the pompom chief!"

draw_set_font(fon_main)
draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_set_color(c_black);
draw_text(16, 20, string(player.pompoms_met) + "/" + string(pompom_count) + final_label)
