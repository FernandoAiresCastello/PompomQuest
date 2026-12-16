var player = collision_circle(x, y, interaction_range, obj_player, false, true);

if (player != noone) {
    if (!instance_exists(dialog)) {
		if (dialog_text != "") {
			dialog = instance_create_layer(x + 32, y - 60, "Instances", obj_dialog);
			dialog.text = dialog_text
		}
		if (is_chief && player.pompoms_met == instance_number(obj_pompom)) {
			audio_stop_sound(mus_main)
			room_goto(rm_ending)
		}
		if (!player_met) {
			player_met = true
			player.pompoms_met++
		}
    }
}
else {
    if (instance_exists(dialog)) {
        with (dialog) instance_destroy();
        dialog = noone;
    }
}
