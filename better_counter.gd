extends Label

var count = 0
@export var total = 4
@export var my_scene: String

func _ready() -> void:
	visible = false
	self.text = str(count) + " / " + str(total)
	
func reload():
	visible = true
	print("presona 3 reload")
	self.text = str(count) + " / " + str(total)
	if count == total:
		await get_tree().create_timer(3.00).timeout
		get_tree().change_scene_to_file(my_scene)
		pass
		# pull up next screen thing
