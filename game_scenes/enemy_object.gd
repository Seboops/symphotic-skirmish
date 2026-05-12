extends Control
class_name EnemyObject
@onready var animated_sprite_2d : AnimatedSprite2D = $AnimatedSprite2D
@export var enemy_data : Enemy

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	enemy_data.health = enemy_data.max_health
	animated_sprite_2d.sprite_frames = enemy_data.sprite_frames
	animated_sprite_2d.play("idle")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
