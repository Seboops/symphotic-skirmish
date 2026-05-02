extends Button
@export var added_number : ChordCreator.ADDED_NUMBERS
@export var chord_creator : ChordCreator

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	toggled.connect(fire)

func fire(toggled_on : bool):
	chord_creator.set_added_number(added_number,toggled_on)
