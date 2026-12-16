extends Node

const SPEED := 3.0;
const max_y := -1;
const min_y := 0.5;

@export var target: Node3D;
@export var angle_degrees := 15.0;
@export var top_y := 0.5;
@export var bottom_y := -1.0;

var tween: Tween;

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("down"):
		toggle_position();

func toggle_position() -> void:
	if not target:
		return;
	if tween and tween.is_running():
		return;

	var middle_y := (top_y + bottom_y) / 2.0;
	var goal_y: float;

	if target.global_position.y > middle_y:
		goal_y = bottom_y;  
	else:
		goal_y = top_y;    

	var offset_y := goal_y - target.global_position.y;
	var offset_x := absf(offset_y) * tan(deg_to_rad(angle_degrees));
	var end_position := target.global_position + Vector3(offset_x, offset_y, 0.0);

	var going_down := goal_y == bottom_y;
	if going_down:
		target.set("underground", true);

	tween = create_tween();
	tween.tween_property(target, "global_position", end_position, end_position.distance_to(target.global_position) / SPEED);
	tween.finished.connect(func(): target.set("underground", going_down));
