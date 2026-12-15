extends RigidBody3D



#@export var Pos1: Vector3
@export var MovementCurve: Curve3D
@export var Speed: float = 1

var StartPos: Vector3

var CurrentPoint: int = 0



func _ready() -> void:
	StartPos = global_position



func _physics_process(_delta: float) -> void:
	global_position = lerp(global_position, StartPos + MovementCurve.get_point_in(0), 0.25)
	
	if global_position == StartPos + MovementCurve.get_point_position(CurrentPoint):
		if CurrentPoint < MovementCurve.point_count - 1:
			CurrentPoint += 1
		elif CurrentPoint == MovementCurve.point_count - 1:
			#CurrentPoint -= 1
			CurrentPoint = 0
