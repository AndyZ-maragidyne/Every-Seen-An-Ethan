extends Sprite2D


func pop_off():
	var original_scale = scale
	var pop_scale = original_scale * 10

	var tween := create_tween()
	tween.tween_property(self, "scale", pop_scale, 1.5)
	tween.tween_property(self, "scale", scale, 1.5)
	
	#tween.interpolate_value(self.scale, original_scale, pop_scale, 0.5, Tween.TRANS_LINEAR)
#	tween.tween_property(self, "scale", pop_scale, 0.1).as_sequence()
#	tween.tween_property(self, "scale", original_scale, 0.1)
