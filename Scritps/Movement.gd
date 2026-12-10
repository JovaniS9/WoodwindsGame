extends Node3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("plsssssss");


const SPEED := 2.5
func _process(delta: float) -> void:
	var dir := Input.get_axis("left", "right")
	global_position.x += dir * SPEED * delta
	
func _physics_process(_delta):
	
	#Camera handling
	var camera_position = $Camera_Controller.position;
	camera_position.x = lerp(camera_position.x, position.x, 0.05);
	camera_position.z = lerp(camera_position.z, position.z, 0.05);
	camera_position.y = lerp(camera_position.y, position.y, 0.05);
	$Camera_Controller.position = camera_position;
