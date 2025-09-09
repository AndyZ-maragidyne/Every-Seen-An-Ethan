extends Button


func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://skew.tscn")
	pass # Replace with function body.


func _on_manimenu_pressed() -> void:
	get_tree().change_scene_to_file("res://mainMenu.tscn")
	pass # Replace with function body.
