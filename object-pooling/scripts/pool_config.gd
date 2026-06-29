extends Resource
class_name PoolConfig

@export var pooled_scene: PackedScene
@export var initial_size: int = 200
@export var max_size: int = 500

@export_group("Interface")
@export var activate_method: StringName = &"activate"
@export var deactivate_method: StringName = &"deactivate"
@export var deactivate_signal: StringName = &"despawn_requested"
