extends BaseElectricalComponent
class_name Resistor



@export var Divider: float = 2 ## LOOK, I KNOW ITS NOT CORRECT, I KNOW ITS NOT IN OHMS. AND FRANKLY THIS IS MOSTLY A DEBUG ITEM, I ALSO AM NOT AN ENGINEER NOR AN ELECTRICIAN SO YEAH, IM SORRY!!



func _process(_delta: float) -> void:
	IsBriged = false
	ElectricalOutput = ElectricalInput / Divider
