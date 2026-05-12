@tool
extends Control
class_name Note
enum HEAD_TEXTURES {QUARTER,HALF,WHOLE}
enum ACCIDENTALS {NONE,SHARP,FLAT,NATURAL}


@export var beats : MusicGlobals.BEATS = 1
@export var accidental : ACCIDENTALS

@export var head_textures : Dictionary[HEAD_TEXTURES,Texture2D]
@export var accidental_textures : Dictionary[ACCIDENTALS,Texture2D]

@onready var head : TextureRect = $head
@onready var stalk : TextureRect = $stalk
@onready var flag1 : TextureRect = $stalk/flag
@onready var flag2 : TextureRect = $stalk/flag2
@onready var dot : TextureRect = $dot
@onready var accidental_texture_rect :TextureRect = $accidental
@export_tool_button("Update Display","RotateLeft") var update_display_button = update_display


@onready var last_position : Vector2 = global_position
var stalk_angular_velocity : float = 0
var stalk_length : float = 62

@export var flip_note_head : bool
var note_head_position_when_flipped : Vector2 = Vector2(13,-16)
var note_head_position_when_not_flipped : Vector2 = Vector2(-16,-16)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_display()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	stalk_angular_velocity += ((last_position.x-global_position.x)*cos(stalk.rotation))/(delta*36000) 
	stalk_angular_velocity += ((last_position.y-global_position.y)*sin(stalk.rotation))/(delta*36000) 
	
	stalk.rotation += stalk_angular_velocity
	if stalk_angular_velocity < 0 and stalk.rotation < -1*PI/8:
		stalk_angular_velocity *= -1
	if stalk_angular_velocity > 0 and stalk.rotation > 3*PI/8:
		stalk_angular_velocity *= -1
	stalk_angular_velocity -= stalk.rotation*delta*2
	stalk_angular_velocity *= 0.9
	
	
	last_position = global_position
func update_display() -> void:
	if flip_note_head:
		head.position = note_head_position_when_flipped
	else:
		head.position = note_head_position_when_not_flipped
	stalk_angular_velocity = 0
	stalk.rotation = 0
	flag1.visible = false
	flag2.visible = false
	dot.visible = false
	accidental_texture_rect.texture = accidental_textures[accidental]
	if beats == MusicGlobals.BEATS.WHOLE:
		head.texture = head_textures[HEAD_TEXTURES.WHOLE]
		stalk.visible = false
	else:
		stalk.visible = true
		if beats == MusicGlobals.BEATS.HALF or beats == MusicGlobals.BEATS.DOTTED_HALF:
			head.texture = head_textures[HEAD_TEXTURES.HALF]
		else:
			head.texture = head_textures[HEAD_TEXTURES.QUARTER]
		
		if beats == MusicGlobals.BEATS.DOTTED_HALF or beats == MusicGlobals.BEATS.DOTTED_QUARTER:
			dot.visible = true
		
		if beats == MusicGlobals.BEATS.EIGHTH:
			flag1.visible = true
		if beats == MusicGlobals.BEATS.SIXTEENTH:
			flag1.visible = true
			flag2.visible = true
