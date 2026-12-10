extends Element
class_name Fire



@export var Area: Area3D
@export var CShape: CollisionShape3D
@export var Sprite: AnimatedSprite3D
@export var GrowTimer: Timer
@export var RBody: RigidBody3D
@export var DebugLabel: Label3D
@export var Size: float = 1.0

var FireBody: Node3D



func _ready() -> void:
	CShape.shape = SphereShape3D.new()
	CShape.shape.radius = Size
	Area.body_entered.connect(Collide)
	Area.body_exited.connect(UnCollide)
	GrowTimer.timeout.connect(Grow)
	GrowTimer.start()
	Sprite.play()



func _process(_delta: float) -> void:
	CShape.shape.radius = Size
	
	DebugLabel.text = str("Size: ", Size, " Heat: ", Temperature)
	
	SetTemprature(300.0 * Size)
	
	if FireBody != null:
		if FireBody.has_method("TakeDamage"):
			FireBody.TakeDamage.rpc(0.1)
		if FireBody.has_method("Fire"):
			FireBody.Size += Size
			FireBody.scale += scale
			await get_tree().create_timer(0.1).timeout
			queue_free()
		#if FireBody.is_in_group("Flammable"):
			#print("Oh burn, burn, burn!")
		if FireBody.is_in_group("Extinguish"):
			if Size - 1 > 0:
				Size -= 1
			else:
				queue_free()



func Collide(_Body: Node3D):
	if not _Body.is_in_group("Unburnable"):
		FireBody = _Body
func UnCollide(_Body: Node3D):
	if FireBody:
		if _Body == FireBody:
			FireBody = null



func Grow():
	if Size >= 0.95:
		if FireBody != null:
			if FireBody.is_in_group("Flammable"):
				Size += 1.0
				FireBody.queue_free()
			var Spark: Fire = preload("res://Scenes/Templates/Fire.tscn").instantiate()
			Global.ObjectSpawner.add_child(Spark, true)
			Spark.global_position = RBody.global_position
			Spark.Size = 0.1
			Spark.scale = Vector3(0.1,0.1,0.1)
			var Force = Force3D.new()
			RBody.add_child(Force, true)
			Force.Velocity = Vector3(randf(),randf() * 2, randf())
			Force.F = 1
			Force.SetupFinished.emit()
			Force.Move()
