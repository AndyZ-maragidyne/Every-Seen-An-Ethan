extends Sprite2D


var dance_speed := 5.0     # how fast it "wiggles"
var dance_amount := 2.0    # how much it scales left/right

func _process(delta: float) -> void:
	# Original scale is 1.0 — add a sine wave to the x scale
	scale.x = sin(Time.get_ticks_msec() / 1000.0 * dance_speed) * dance_amount
