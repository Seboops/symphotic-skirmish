extends PanelContainer
class_name InfoStatusIndicator

@export var displayed_text : String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update()

func update():
	$Label.text = displayed_text

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
