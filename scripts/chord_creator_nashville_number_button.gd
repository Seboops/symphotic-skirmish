extends Button
@export var nashville_number : int = 1
@export var chord_creator : ChordCreator
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	button_down.connect(fire)

func fire():
	chord_creator.set_nashville_number(nashville_number)
