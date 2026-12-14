extends Node3D


const SPEED := 5.0
func _process(delta: float) -> void:
	if global_position.y >= 0.49:
		var dir := Input.get_axis("left", "right");
		global_position.x += dir * SPEED * delta
	
func _physics_process(_delta):
	
	#Camera handling
	var camera_position = $Camera_Controller.position;
	camera_position.x = lerp(camera_position.x, position.x, 0.05);
	camera_position.z = lerp(camera_position.z, position.z, 0.05);
	camera_position.y = lerp(camera_position.y, position.y, 0.05);
	$Camera_Controller.position = camera_position;
