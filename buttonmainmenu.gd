extends Button


func _ready() -> void:
	Backgroundmusic.get_node("AudioStreamPlayer").stream_paused = true
	
	
func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://mainMenu.tscn")
	pass # Replace with function body.
