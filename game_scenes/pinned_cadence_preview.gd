extends Control
@export var chord_label_object :PackedScene
@onready var label : Label = $Label
@onready var ChordLabels : FlowContainer = $Label/ChordLabels
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	CadencesHandler.pinned_cadence_changed.connect(_pinned_cadence_changed)

func _pinned_cadence_changed(new_value : CadenceHandlerClass.CADENCES):
	label.text = CadencesHandler.cadence_dictionary[new_value].cadence_name
	for i in ChordLabels.get_children():
		i.queue_free()
	for i in CadencesHandler.cadence_dictionary[new_value].chords:
		var new_chord_label = chord_label_object.instantiate()
		if new_chord_label is ChordLabel:
			new_chord_label.chord_data = i
			ChordLabels.add_child(new_chord_label)
		else:
			push_warning("new chord label for CadencePreview is not a ChordLabel object.")
			new_chord_label.queue_free()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
