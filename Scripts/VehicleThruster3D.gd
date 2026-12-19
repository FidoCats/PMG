@tool

extends VehicleAttachment3D
class_name VehicleThruster3D



@export var ThrustForce: Vector3 = Vector3(0,1,0)
@export var Rotate: bool = false
@export var MaxForce: Vector3 = Vector3(0,10,0)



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
		if not Rotate:
			#if Parent.linear_velocity < MaxForce:
			#	var Force: Force3D = Force3D.new()
			#	Parent.add_child(Force, true)
			#	Force.Velocity = lerp(Force.Velocity, Velocity, 0.1)
			#	Force.SetupFinished.emit()
			#	await get_tree().create_timer(0.1).timeout
			Velocity *= ElectricalInput / Parent.mass 
			var UsedVelocity = global_transform.basis * Velocity
			#if Parent is BaseVehicle:
			Parent.linear_velocity = lerp(Parent.linear_velocity, UsedVelocity, 0.15)
			#print(Parent.linear_velocity)
		else:
			Velocity *= ElectricalInput 
			var UsedVelocity = transform.basis * Velocity
			#if Parent is BaseVehicle:
			Parent.angular_velocity = lerp(Parent.angular_velocity, UsedVelocity / Parent.mass, 0.15)
	else:
		Velocity = Vector3.ZERO
