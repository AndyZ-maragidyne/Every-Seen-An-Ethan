extends Sprite2D

var spin_speed := 1080.0 # degrees per second

func _ready():
	spin()
	
func spin():
	var tween = create_tween()
	tween.tween_property(self, "rotation_degrees", rotation_degrees + 360, 0.3)
	await get_tree().create_timer(1.00).timeout
	spin()
