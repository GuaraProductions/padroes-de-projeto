extends Node2D
class_name NaiveBullet

@export var speed: float = 600.0
@export var lifetime: float = 1

@onready var lifetime_timer: Timer = %LifetimeTimer

var velocity: Vector2 = Vector2.ZERO

func _ready() -> void:
	add_to_group("bullets")
	lifetime_timer.timeout.connect(_on_lifetime_timeout)
	lifetime_timer.start(lifetime)

func _physics_process(delta: float) -> void:
	position += velocity * delta

func _on_lifetime_timeout() -> void:
	queue_free()
