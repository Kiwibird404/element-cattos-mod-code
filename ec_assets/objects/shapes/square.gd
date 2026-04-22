class_name Square extends Shape

func _draw() -> void:
	draw_rect(Rect2(-40, -40, 80, 80), Color.BLACK)


func _on_tree_entered() -> void:
	glob.particles += 1

func _on_tree_exiting() -> void:
	glob.particles -= 1
