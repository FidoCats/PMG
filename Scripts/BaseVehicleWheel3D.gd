@tool

extends RigidBody3D
class_name BaseVehicleWheel3D



@export var Spring: float = 0.5
@export var SteerAmount: float = 0.0
@export var Roll: float = 0.0
@export var Radius: float = 0.5

var Origin: Vector3
var Parent: Node3D
var Ray: RayCast3D



func _ready() -> void:
	Origin = position
	if get_parent() is BaseVehicle3D:
		Parent = get_parent()
		if Parent != null:
			freeze_mode = RigidBody3D.FREEZE_MODE_KINEMATIC
			freeze = true
			rotation = Vector3.ZERO
			global_rotation = Vector3.ZERO
		var Shape: Node3D = get_child(0)
		if Shape is CollisionShape3D:
			Shape.shape = CylinderShape3D.new()
			if Shape.shape is CylinderShape3D:
				Shape.shape.radius = Radius
				Shape.shape.height = Radius / 2
		Ray = RayCast3D.new()
		Parent.add_child(Ray, true)
		Ray.add_exception(Parent)
		Ray.add_exception(self)
		Ray.position = Origin
		Ray.target_position = Vector3(0,-Radius,0)
		rotation = Vector3.ZERO
		global_rotation = Vector3.ZERO



func _process(_delta: float) -> void:
	if Ray.is_colliding():
		position = lerp(position, Ray.get_collision_point(), Spring)
		if Roll != 0:
			Parent.linear_velocity = lerp(Parent.linear_velocity, Vector3(Parent.linear_velocity.x, Parent.linear_velocity.y, -Roll), 0.25)
	else:
		position.y = lerp(position.y, Radius, Spring)
