extends BaseElectricalComponent
class_name DebugElectricityGenerator



@export var OutputLabel: Label3D
@export var Output: float = 10.0



func _process(_delta: float) -> void:
	ElectricalOutput = Output
	
	OutputLabel.text = str("Output: ", ElectricalOutput)
