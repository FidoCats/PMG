extends Element
class_name Water



@export var Size: float = 0.1
@export var Area: Area3D



func _ready() -> void:
	Area.body_entered.connect(Touch)




func Touch(_Body: Node3D):
	if _Body.has_node("Water"):
		_Body.Size += Size
