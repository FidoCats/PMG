extends RigidBody3D
class_name BaseVehicle3D



signal Powered

@export_category("BaseElectricalComponent")
@export var IsEnd: bool = false
@export var IsStart: bool = false
@export var MinInput: float = 1.0
@export var MaxInput: float = 2.0
@export var IsBriged: bool = true
@export var UseElectricity: bool = true
@export_category("Prefrences")
@export var IsArial: bool = false
@export_category("Properties")
@export var Health: float = 100
@export_category("Nodes")
@export var PilotSeat: Seat3D
@export var Attachments: Array[VehicleAttachment3D] = []
@export_category("Assets")

var UsedBy: Node3D = null

var IsDead: bool = false

var Wheels: Array[BaseVehicleWheel3D] = []

var IsPowered: bool = false
var ElectricalInput: float = 0.0
var ElectricalOutput: float = 0.0



func _ready() -> void:
	#if not is_in_group("Electrical"):
	#	add_to_group("Electrical")
	if PilotSeat:
		PilotSeat.Used.connect(Pilot)
		PilotSeat.UnUsed.connect(Pilot)



func _process(_delta: float) -> void:
	if UseElectricity:
		HandleElectricity()



func Pilot(User: Node3D):
	if User != null:
		if User != self:
			if User.is_in_group("Alive") or User.is_class("Player"):
				UsedBy = User
	else:
		UsedBy = null



func Drive(_delta: float):
# add movement here
	if UsedBy != null:
		if UsedBy.is_multiplayer_authority():
			pass



func GetWheels() -> Array:
	var WheelsFound = []
	for i in get_children():
		if i is BaseVehicleWheel3D:
			WheelsFound.append(i)
	return WheelsFound



func HandleElectricity():
	if IsBriged:
		if IsEnd:
			ElectricalOutput = 0.0
		else:
			ElectricalOutput = ElectricalInput
		
		if IsStart:
			ElectricalInput = 0.0
	else:
		ElectricalInput = 0.0
		ElectricalOutput = 0.0
	
	if ElectricalInput >= MinInput and ElectricalInput <= MaxInput:
		IsPowered = true
		Powered.emit()
	else:
		IsPowered = false



@rpc("any_peer","call_local")
func TakeDamage(Damage: float):
	Health -= Damage



@rpc("any_peer","call_local")
func Death():
	IsDead = true
	queue_free()
