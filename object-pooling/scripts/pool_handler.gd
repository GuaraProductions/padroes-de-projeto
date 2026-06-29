extends Node
class_name PoolHandler

@export var pool_config: PoolConfig

var _inactive: Array[Node] = []
var _active: Array[Node] = []

func _ready() -> void:
	for i in pool_config.initial_size:
		_inactive.append(_instantiate_pooled())

func spawn(setup_data: Dictionary = {}) -> Node:
	var instance: Node = _inactive.pop_back() if not _inactive.is_empty() else _grow()
	if instance == null:
		return null
	_active.append(instance)
	instance.call(pool_config.activate_method, setup_data)
	return instance

func _on_despawn_requested(instance: Node) -> void:
	_active.erase(instance)
	instance.call(pool_config.deactivate_method)
	_inactive.append(instance)

func _grow() -> Node:
	if _active.size() + _inactive.size() >= pool_config.max_size:
		return null
	return _instantiate_pooled()

func _instantiate_pooled() -> Node:
	var instance: Node = pool_config.pooled_scene.instantiate()
	add_child(instance)
	instance.call(pool_config.deactivate_method)
	instance.connect(pool_config.deactivate_signal, _on_despawn_requested.bind(instance))
	return instance
