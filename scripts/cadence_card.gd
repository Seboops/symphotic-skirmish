extends Control
@onready var card_texture_front : TextureRect = $FrontImage
@onready var label : Label = $FrontImage/Label
@export var cadence : CadenceHandlerClass.CADENCES

var y_rotation : float = 0
var y_rotation_velocity : float = 0

var last_mouse_position : Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	last_mouse_position = get_global_mouse_position()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_local_mouse_position().x > 0 and get_local_mouse_position().y > 0 and get_local_mouse_position().x < size.x and get_local_mouse_position().y < size.y:
		y_rotation_velocity += (get_global_mouse_position().x - last_mouse_position.x) / (delta*300)
	y_rotation_velocity *= 0.7**(10*delta)
	y_rotation_velocity += angle_difference(y_rotation,0)*delta*10
	y_rotation = wrapf(y_rotation + delta*y_rotation_velocity,-PI,PI)
	card_texture_front.scale.x = cos(y_rotation)
	last_mouse_position = get_global_mouse_position()

func refresh():
	label.text = CadencesHandler.cadence_dictionary[cadence].cadence_name
