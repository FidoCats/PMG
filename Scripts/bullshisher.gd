extends RigidBody3D



@export var SceneTable: Array[PackedScene]
@export var Spawner: Marker3D



func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("LMB"):
		var ChosenScene: PackedScene = SceneTable.pick_random()
		match ChosenScene.resource_name:
			_:
				pass
		
		if ChosenScene != null:
			var Scene: Node3D = ChosenScene.instantiate()
			Global.ProjectileSpawner.add_child(Scene, true)
			Scene.global_transform = Spawner.global_transform
			if Scene.has_method("set_freeze_enabled"):
				Scene.set_freeze_enabled(false)
			var Force = Force3D.new()
			Scene.add_child(Force)
			Force.Velocity = Vector3(0,0,1)
			Force.F = randf_range(1,10)
			Force.SetupFinished.emit()
