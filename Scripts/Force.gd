## Add this as a var using Force.new(), then set whichever variables you need and emit the  SetupFinished signal. :]

extends RayCast3D
class_name Force3D



## This signal does almost the same thing as the Move() function, It is advised to use this signal instead of directly calling the Move() function.
signal SetupFinished

@export var DeleteAfterDone: bool = true
@export var AutoMove: bool = true

## This is basically a multiplier of Velocity.
@export var F: float = 1.0

## This is the applied velocity, later multiplied by the Parent object's transform.basis and F.
@export var Velocity: Vector3 = Vector3(0,0,-1)

var Parent: Node3D



func _enter_tree() -> void:
	if get_parent().has_method("set_freeze_enabled") or get_parent().is_class("CharacterBody3D"):
		Parent = get_parent()
		#print(Parent)
	
	if AutoMove:
		SetupFinished.connect(Move)
	
	debug_shape_custom_color = Color(0.5,0.55,0.85)
	debug_shape_thickness = 25
	
	
	
	
	await SetupFinished
	
	if Parent:
		position = Parent.global_position
		rotation = Parent.global_rotation
	target_position = Vector3.ZERO
	#target_position.z = Velocity.z * F
	target_position = (Velocity * F)

##This is the main function, call it or emit SetupFinished to activate the Force.
func Move() -> void:
	## The Actual Moving function
	if Parent:
		look_at(-Velocity)
		var UsedVelocity = Parent.transform.basis * Velocity * F
		if Parent.has_method("set_freeze_enabled"):
			Parent.linear_velocity += UsedVelocity
			#print("UsedVelocity: \n", UsedVelocity)
		elif Parent.is_class("CharacterBody3D"):
			Parent.velocity += UsedVelocity
		
		if DeleteAfterDone:
			await get_tree().create_timer(0.25).timeout
			queue_free()
