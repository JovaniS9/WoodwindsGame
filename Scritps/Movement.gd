extends Sprite2D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var movDir = Input.get_vector("left", "right", "up", "down");
	print(movDir);
	global_position += movDir.normalized() * 500 * delta;
