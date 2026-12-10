extends Node

const SPEED := 3.0;
const min_y := 0.5;

@export var target: Node3D;
@export var angle_degrees := 15.0;

func _process(delta: float) -> void:
	if target and Input.is_action_pressed("up"):
		
		if target.global_position.y >= min_y:
			return;	
		var angle := deg_to_rad(angle_degrees);
		var dir := Vector3(sin(angle),cos(angle),0.0);
		target.global_position += dir * SPEED * delta;
		target.global_position.y = min(target.global_position.y, min_y);	
	
