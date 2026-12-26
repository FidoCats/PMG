extends WirelessLink
class_name WirelessController



var UsedBy: Node3D



func _physics_process(_delta: float) -> void:
	if UsedBy != null:
		if UsedBy is Player:
			if UsedBy.is_multiplayer_authority():
				if UsedBy.CanMove == false:
					if Input.is_action_pressed("Jump"):
						Send(ElectricalInput, Frequency)
					if Input.is_action_pressed("Run"):
						Send(ElectricalInput, Frequency + 1)
					if Input.is_action_pressed("Up"):
						Send(ElectricalInput, Frequency + 2)
					if Input.is_action_pressed("Down"):
						Send(ElectricalInput, Frequency + 3)
					if Input.is_action_pressed("Left"):
						Send(ElectricalInput, Frequency + 4)
					if Input.is_action_pressed("Right"):
						Send(ElectricalInput, Frequency + 5)
					#print(UsedBy," ",UsedBy.CanMove)



func Interact(_Body: Node3D, _User: Node3D):
	if UsedBy == null:
		if _User != null:
			UsedBy = _User
			if UsedBy is Player:
				UsedBy.CanMove = false
				print(_Body, " is now controlled.")
				print(UsedBy.name, ".CanMove = ", UsedBy.CanMove)
	else:
		if UsedBy is Player:
			UsedBy.CanMove = true
			print("UsedBy.CanMove = ", UsedBy.CanMove, "Should be true")
			UsedBy = null
			print(_Body, " is no longer controlled.")
