extends Node

const SPEED := 3.0;

@export var target: Node3D;

func _process(delta: float) -> void:
	if target and Input.is_action_pressed("up"):
		target.global_position.y += SPEED * delta;
