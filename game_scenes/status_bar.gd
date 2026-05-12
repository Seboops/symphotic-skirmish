extends HBoxContainer
class_name InfoStatusBar
@export var displayed_text : String
@export var amount_zero_to_hundred : float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update()

func update():
	$Label.text = displayed_text
	$ProgressBar.value = amount_zero_to_hundred

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
