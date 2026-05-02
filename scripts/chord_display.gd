@tool
extends Control
class_name ChordDisplay
var note_array : Array[bool]
@onready var v_box_container : VBoxContainer = $VBoxContainer

@export var note_object : PackedScene

@export var chord_data : ChordData

@export_tool_button("Update Chord Layout","ArrayMesh") var update_chord_button = refresh

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	refresh()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func refresh():
	for child in v_box_container.get_children():
		child.queue_free()
	note_array = MusicGlobals.get_note_bool_array_from_chord_data(chord_data)
	var reversed_array = note_array.duplicate(); reversed_array.reverse()
	var note_id :int = reversed_array.size()-1
	for i in reversed_array:
		if i:
			var new_note = note_object.instantiate()
			if new_note is Note:
				new_note.beats = chord_data.length
				if !MusicGlobals.in_scale[note_id%12]:
					new_note.accidental = Note.ACCIDENTALS.FLAT
			v_box_container.add_child(new_note)
			
		else:
			v_box_container.add_spacer(false)
		note_id -= 1
	
