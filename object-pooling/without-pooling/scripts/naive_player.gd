extends CharacterBody2D
class_name NaivePlayer

@export var bullet_scene: PackedScene
@export var move_speed: float = 300.0
@export var fire_interval: float = 0.1
@export var bullets_per_burst: int = 16

@onready var fire_timer: Timer = %FireTimer

func _physics_process(_delta: float) -> void:
	var input_dir: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_dir * move_speed
	move_and_slide()

func _process(_delta: float) -> void:
	if Input.is_action_pressed("fire") and fire_timer.is_stopped():
		fire_timer.start(fire_interval)
		_fire_burst()

func _fire_burst() -> void:
	for i in bullets_per_burst:
		var angle: float = TAU * i / bullets_per_burst
		var direction: Vector2 = Vector2.RIGHT.rotated(angle)
		var bullet: NaiveBullet = bullet_scene.instantiate()
		bullet.position = position
		bullet.velocity = direction * bullet.speed
		get_parent().add_child(bullet)
