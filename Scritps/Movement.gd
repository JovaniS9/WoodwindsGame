extends CharacterBody3D

@export var jump_velocity: float = 4.5;
@export var jump_speed = 1.0;

var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity");

@onready var default_mask: int = collision_mask;

var underground: bool = false:
	set(value):
		underground = value;
		collision_mask = 0 if value else default_mask;
		velocity = Vector3.ZERO;

const SPEED := 5.0;

func _process(delta: float) -> void:
	if global_position.y >= 0.49:
		var dir := Input.get_axis("left", "right");
		global_position.x += dir * SPEED * delta;
	
func _physics_process(delta: float) -> void:
	
	#Camera handling
	var camera_position = $Camera_Controller.position;
	camera_position.x = lerp(camera_position.x, position.x, 0.05);
	camera_position.z = lerp(camera_position.z, position.z, 0.05);
	camera_position.y = lerp(camera_position.y, position.y, 0.05);
	$Camera_Controller.position = camera_position;
	
	if underground:
		return;
	
	if not is_on_floor():
		velocity.y -= gravity * delta;

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity;

	var direction := Input.get_axis("left", "right");

	if direction:
		velocity.x = direction * jump_speed;
	else:
		velocity.x = move_toward(velocity.x, 0, jump_speed);

	move_and_slide();
	

	
