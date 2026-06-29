extends Node2D
class_name Bullet

signal lifetime_timeout()

@export var speed: float = 600.0
@export var lifetime: float = 2.0
@onready var lifetime_timer: Timer = %LifetimeTimer

var velocity: Vector2 = Vector2.ZERO

func _ready() -> void:
	lifetime_timer.timeout.connect(func(): lifetime_timeout.emit())

func _physics_process(delta: float) -> void:
	position += velocity * delta

func activate(setup_data: Dictionary) -> void:
	position = setup_data.get("position", Vector2.ZERO)
	velocity = setup_data.get("direction", Vector2.RIGHT) * speed
	visible = true
	set_physics_process(true)
	lifetime_timer.start(lifetime)
	add_to_group("bullets")

func deactivate() -> void:
	visible = false
	set_physics_process(false)
	lifetime_timer.stop()
	remove_from_group("bullets")
