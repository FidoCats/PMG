@tool

extends VehicleAttachment3D
class_name VehicleStabilizer3D



@export var On: bool = false
@export var Speed: float = 0.25



func _physics_process(_delta: float) -> void:
	if On:
		if ElectricalInput > 0:
			if Parent is BaseVehicle3D:
				if Parent.rotation_degrees.y != 0:
					Parent.rotation_degrees.y = lerp(Parent.rotation_degrees.y, 0, Speed * ElectricalInput)
					print("Rot.Y == ", Parent.rotation_degrees.y)
				if Parent.rotation_degrees.z != 0:
					Parent.rotation_degrees.z = lerp(Parent.rotation_degrees.z, 0, Speed * ElectricalInput)
					print("Rot.Z == ", Parent.rotation_degrees.z)
				if Parent.linear_velocity.y != 0:
					Parent.linear_velocity.y = lerp(Parent.linear_velocity.y, 0, Speed * ElectricalInput)
					print(Parent.linear_velocity.y)



func Enable():
	On = !On
