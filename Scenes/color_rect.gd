extends ColorRect

var intensity = 0.0;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	material.set_shader_parameter("intensity", intensity)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print(Global.PlayerHealth);
	
	if Global.PlayerHealth == 1:
		intensity = 0.4;
		material.set_shader_parameter("intensity", intensity)
		
	if Global.PlayerHealth == 2:
		intensity = 0.5;
		material.set_shader_parameter("intensity", intensity)
	
	#if Global.PlayerHealth == 3:
		intensity = 0.6;
		material.set_shader_parameter("intensity", intensity)
