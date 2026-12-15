@tool

extends VehicleAttachment3D
class_name VehicleThruster3D



@export var ThrustForce: Vector3 = Vector3(0,1,0)



func _ready() -> void:
	Powered.connect(Thrust)
	SetParent()



func _physics_process(_delta: float) -> void:
	if ElectricalInput > 0:
		Thrust()
#	if Parent.is_multiplayer_authority():
#		if Input.is_action_pressed("Run"):
#			



func Thrust(Velocity: Vector3 = ThrustForce):
	if ElectricalInput > 0:
		Velocity *= ElectricalInput 
		var UsedVelocity = transform.basis * Velocity
		#if Parent is BaseVehicle:
		Parent.linear_velocity = lerp(Parent.linear_velocity, UsedVelocity / Parent.mass, 0.15)
		print(Parent.linear_velocity)
	else:
		Velocity = Vector3.ZERO
