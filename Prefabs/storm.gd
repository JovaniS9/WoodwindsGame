extends Area3D

@onready var timer: Timer = $Timer
var timer_started = false
var health = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("cube ready")
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: CharacterBody3D) -> void:
	print("Touched: ", body.name)
	Global.PlayerHealth = Global.PlayerHealth + 1
	if !timer_started:
		$Timer.start()
		timer_started = true

func _on_body_exited(body: CharacterBody3D) -> void:
	$Timer.stop()
	timer_started = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.PlayerHealth == 4:
		get_tree().reload_current_scene()
		Global.PlayerHealth = 0;


@export var speed: float = 5.0
var direction: float = -1.0  

func _physics_process(delta: float) -> void:
	global_position.x += direction * speed * delta


func _on_timer_timeout() -> void:
	print("you died")
	Global.PlayerHealth = Global.PlayerHealth + 1
	#timer_started = false
