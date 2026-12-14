extends Node

const SPEED := 3.0;
const max_y := -1;

@export var target: Node3D;
@export var angle_degrees := 15.0;
@export var bottom_y := -1.0;

var tween: Tween;

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("down"):
		move_to_bottom();

func move_to_bottom() -> void:
	if not target or target.global_position.y <= bottom_y:
		return;
	if tween and tween.is_running():
		return;

	var angle := deg_to_rad(angle_degrees);
	var dir := Vector3(sin(angle), -cos(angle), 0.0);

	# distance along the angled line until Y reaches bottom_y
	var distance := (target.global_position.y - bottom_y) / cos(angle);
	var end_position := target.global_position + dir * distance;

	tween = create_tween();
	tween.tween_property(target, "global_position", end_position, distance / SPEED);
