extends VBoxContainer
class_name DamageValuePreview
@export var damage_value : DamageValue:
	set(new_value):
		damage_value = new_value
		update_with(damage_value)
## this is used by other scripts (like cadence_book.gd), not this one.
@export var parent_to_hide_if_irrelevant : Control

var initialized : bool = false
var damage_labels : Dictionary[DamageValue.DAMAGE_TYPES,Label]
var damage_prefixes : Dictionary[DamageValue.DAMAGE_TYPES,String] = {
	DamageValue.DAMAGE_TYPES.NORMAL_DAMAGE : "Normal Damage:",
	DamageValue.DAMAGE_TYPES.SADNESS_POINTS : "Sadness Damage:"
}




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	initialize()

func initialize():
	initialized = true
	for i in DamageValue.DAMAGE_TYPES.values():
		var new_label = Label.new()
		add_child.call_deferred(new_label)
		damage_labels.set(i,new_label)
	

func update_with(new_damage_value : DamageValue):
	if !initialized: initialize()
	for i in damage_labels.keys():
		if new_damage_value.damages.get(i,0) == 0:
			damage_labels[i].visible = false
		else:
			damage_labels[i].visible = true
			damage_labels[i].text = damage_prefixes.get(i,i) + str(new_damage_value.damages.get(i,0)) 
			
	
