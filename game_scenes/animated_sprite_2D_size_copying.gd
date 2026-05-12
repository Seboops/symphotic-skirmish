@tool
extends Control
class_name AnimatedSprite2dSizeCopier
##has to be an AnimatedSprite2D
@export var copy : AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update()
	copy.frame_changed.connect(update)

func update():
	custom_minimum_size = copy.sprite_frames.get_frame_texture(copy.animation,copy.frame).get_size()    
