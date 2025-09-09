extends Node2D

var skew_angle := 0.0       # Current skew in degrees
var skew_speed := 90.0      # Degrees per second
var direction := 1          # 1 = increasing, -1 = decreasing

func _process(delta: float) -> void:
	skew_angle += direction * skew_speed * delta

	if direction == 1 and skew_angle >= 90.0:
		# Hit 90 → jump to -90 and reverse direction
		skew_angle = -90.0
		direction = -1
	elif direction == -1 and skew_angle <= 0.0:
		# Back to 0 → switch direction
		skew_angle = 0.0
		direction = 1

	# Apply skew in radians
	var t = transform
	t.x.y = deg_to_rad(skew_angle)
	transform = t
