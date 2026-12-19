@tool

extends BaseElectricalComponent
class_name VehicleAttachment3D



@export var RigidBody: RigidBody3D

var Parent: Node3D



## Use this funtion to set the Parent Vehicle
func SetParent(NewParent = get_parent()):
	Parent = NewParent
	if NewParent == null:
		RigidBody.freeze = false
	else:
		RigidBody.freeze_mode = RigidBody3D.FREEZE_MODE_KINEMATIC
		RigidBody.freeze = true



func _get_configuration_warnings() -> PackedStringArray:
	if RigidBody.freeze == true:
		if Parent is not BaseVehicle3D:
			return["This Node needs a BaseVehicle Parent."]
		else:
			return[]
	else:
		return[]
	#if get_child(0) not is CollisionShape3D: 
