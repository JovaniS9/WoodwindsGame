extends Node3D


const SPEED := 5.0
func _process(delta: float) -> void:
	var dir := Input.get_axis("left", "right")
	global_position.x += dir * SPEED * delta
