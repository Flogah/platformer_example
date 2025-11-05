extends Control

var main_level = preload("res://Level/main.tscn")

# these functions are connected through signals
func _on_start_button_pressed():
	get_tree().change_scene_to_packed(main_level)

func _on_quit_button_pressed():
	get_tree().quit()
