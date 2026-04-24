extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	glob.explosion = 0
	if glob.earth_exploded:
		$HUD/skip.show()
	debug.caminfo = ""

func _on_animation_player_animation_finished(_anim_name):
	glob.earth_exploded = true
	glob.t_power = 0
	glob.pressure = 1
	glob.gravity = 9.81
	glob.inv_open = false
	get_tree().change_scene_to_file("res://ec_assets/scenes/main.tscn")


func _on_vibrate_timeout() -> void:
	if glob.vibrate:
		Input.vibrate_handheld(1750, 1)


func _on_skip_pressed() -> void:
	glob.earth_exploded = true
	glob.t_power = 0
	glob.pressure = 1
	glob.gravity = 9.81
	glob.inv_open = false
	get_tree().change_scene_to_file("res://ec_assets/scenes/main.tscn")
