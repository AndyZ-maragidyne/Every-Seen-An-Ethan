extends Label

var count = 0
@export var total = 4

func _ready() -> void:
	self.text = str(count) + " / " + str(total)
	
func reload():
	print("presona 3 reload")
	self.text = str(count) + " / " + str(total)
	if count == total:
		# pull up a button to do this
		get_parent().get_node("Button").visible = true
		get_parent().get_node("Label2").visible = true
		#get_tree().change_scene_to_file("res://level2.tscn")
		pass
		# pull up next screen thing
