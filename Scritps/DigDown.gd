extends Node

const SPEED := 3.0;
const max := -1;

@export var target: Node3D;

func _process(delta: float) -> void:
	if target and Input.is_action_pressed("down"):
		target.global_position.y -= SPEED * delta;
		target.global_position.y = max(target.global_position.y, max);
