@tool
extends Control
class_name ChordDisplay
var note_array : Array[int]
@onready var note_container : Control = $NoteHolder

@export var note_object : PackedScene

@export var chord_data : ChordData
@export var middle_C_position : int = -6
@export var note_separation : float = 14
@export_tool_button("Update Chord Layout","ArrayMesh") var update_chord_button = refresh

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	refresh()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func refresh():
	for child in note_container.get_children():
		child.queue_free()
	note_array = MusicGlobals.get_note_int_array_from_chord_data(chord_data)
	var reversed_array : Array[int] = note_array.duplicate(); reversed_array.reverse()
	var note_id :int = reversed_array.size()-1
	var last_displacement = -INF
	var flipped_last = true # set to true so the first note isn't flipped
	for i in reversed_array:
		var new_note = note_object.instantiate()
		if new_note is Note:
			new_note.beats = chord_data.length
			if !MusicGlobals.is_note_from_middle_C_in_scale(i):
				new_note.accidental = Note.ACCIDENTALS.SHARP
			note_container.add_child.call_deferred(new_note)
			new_note.set_anchors_preset(Control.PRESET_CENTER)
			var displacement : int = i
			var octaves : int = i/12 # meant to truncate.
			displacement = octaves * 7
			if i%12 != 0:
				displacement += MusicGlobals.half_steps_to_line_space_changes[wrapi(i,0,12)]
				## this should only apply to flat keys. Add this back in once you add keys functionality.  
				#if !is_note_from_middle_C_in_scale(i):
					#displacement += 1
			new_note.position = Vector2.UP * (note_separation*(displacement+middle_C_position))
			if abs(displacement - last_displacement) <= 1 and !flipped_last:
				new_note.flip_note_head = true
				flipped_last = true
			else:
				flipped_last = false
			last_displacement = displacement
		else:
			new_note.queue_free()
