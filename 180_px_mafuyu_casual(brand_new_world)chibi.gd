extends Sprite2D


func _ready():
	tp()

func tp():
	position.x = randi_range(60, 1100)
	position.y = randi_range(85, 550)
	await get_tree().create_timer(0.32258064516).timeout
	tp()
