extends BaseElectricalComponent
class_name WirelessLink



signal Recieved(Volts: float, RadioFrequency: float)
signal Sent(Volts: float, RadioFrequency: float)
signal EndSend(RadioFrequency: float)

@export var Frequency: float = 1.0
@export var Recieving: bool = false
@export var GlowMesh: MeshInstance3D



func _ready() -> void:
	IsBriged = false
	if GlowMesh:
		GlowMesh.visible = false
	Powered.connect(Send)
	EndSend.connect(EndRecieve)
	if not is_in_group("Wireless"):
		add_to_group("Wireless")



func _process(_delta: float) -> void:
	if not Recieving:
		if ElectricalInput > 0:
			Send()



@rpc("any_peer","call_local")
func Send(Volts: float = ElectricalInput, RadioFrequency: float = Frequency):
	if not Recieving:
		Sent.emit(Volts, RadioFrequency)
		IsBriged = true
		#print("Sent!")
		for i in get_tree().get_nodes_in_group("Wireless"):
			if i != self:
				if i is WirelessLink:
					if i.Frequency == RadioFrequency:
						i.Recieve(ElectricalInput, RadioFrequency)
						if ElectricalInput <= 0:
							i.EndRecieve()
		if GlowMesh:
			GlowMesh.visible = true
		await get_tree().create_timer(0.1).timeout
		if ElectricalInput <= 0:
			EndSend.emit()
			EndRecieve()
			for i in get_tree().get_nodes_in_group("Wireless"):
				if i != self:
					if i is WirelessLink:
						if i.Frequency == RadioFrequency:
							if ElectricalInput <= 0:
								i.EndRecieve()
								#print(i,".EndRecieve()")



@rpc("any_peer","call_local")
func Recieve(Volts: float, RadioFrequency: float):
	if Recieving:
		if RadioFrequency == Frequency:
			if Volts > 0:
				#print("Recieved ", Volts)
				Recieved.emit(Volts, RadioFrequency)
				IsBriged = true
				ElectricalInput = Volts
				ElectricalOutput = ElectricalInput
				if GlowMesh:
					GlowMesh.visible = true
				await get_tree().create_timer(0.1).timeout
				if ElectricalInput <= 0:
					EndRecieve()
				#print(ElectricalInput)
				#print(ElectricalOutput)
		#		print("Recieved!")
		#else:
		#	print("Not recieving!")



@rpc("any_peer","call_local")
func EndRecieve():
	ElectricalInput = 0
	if ElectricalInput <= 0:
		if GlowMesh:
			GlowMesh.visible = false
		ElectricalOutput = 0
