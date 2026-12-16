var player = collision_circle(
    x, y,
    interaction_range,
    obj_player,
    false,
    true
);

if (player != noone) {
    if (!instance_exists(dialog)) {
        dialog = instance_create_layer(
            x + 32, y - 48,
            "Instances",
            obj_dialog
        );
		
		dialog.text = dialog_text
    }
}
else {
    if (instance_exists(dialog)) {
        with (dialog) instance_destroy();
        dialog = noone;
    }
}