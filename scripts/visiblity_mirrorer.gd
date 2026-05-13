extends CanvasItem
## This object will be visible if all these objects are visible
@export var objects_to_mirror : Array[CanvasItem]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	visible = objects_to_mirror.all(func (x : CanvasItem): return x.is_visible_in_tree())   
