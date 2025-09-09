extends Area2D

var is_visible = false


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		print("Ethan clicked")
		$Ethan.visible = true
		$ColoredEthan.visible = false
		if !is_visible:
			get_parent().get_node("Label").count += 1
			$Ethan.pop_off()
		is_visible = true
		get_parent().get_node("Label").reload()
	pass # Replace with function body.
