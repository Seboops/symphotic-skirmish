@tool
extends Label
class_name ChordLabel
@export var chord_data : ChordData
@onready var small_label = $SmallLabel

@export_tool_button("Update","RotateRight") var update_button = update_both  
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if chord_data:
		update_both()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_both():
	update_big()
	update_small()

func update_big():
	text = ""
	if chord_data.is_flat:
		text += "♭"
	var roman_numeral : String = MusicGlobals.nashville_number_texts[chord_data.nashville_number] 
	if chord_data.triad == MusicGlobals.TRIADS.MINOR:
		roman_numeral = roman_numeral.to_lower()
	else:
		roman_numeral = roman_numeral.to_upper()
	text += roman_numeral
	
	if chord_data.add_sixth:
		text += "6"
func update_small():
	var smalltext : String = ""
	if chord_data.triad == MusicGlobals.TRIADS.DIMINISHED:
		smalltext += "dim"
	if chord_data.triad == MusicGlobals.TRIADS.AUGMENTED:
		smalltext += "aug"
	
	if chord_data.add_seventh:
		smalltext += "7"
	if chord_data.add_major_seventh:
		smalltext += "Δ7"
	if chord_data.add_flat_ninth:
		smalltext += "add♭9"
	if chord_data.add_ninth:
		smalltext += "add9"
	if chord_data.triad == MusicGlobals.TRIADS.SUSPENDED:
		smalltext += "sus4"
	small_label.text = smalltext
