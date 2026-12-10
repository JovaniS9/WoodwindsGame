extends Area3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("cube ready")
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node3D) -> void:
	print("Touched: ", body.name)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


@export var speed: float = 5.0
var direction: float = -1.0  

func _physics_process(delta: float) -> void:
	global_position.x += direction * speed * delta
