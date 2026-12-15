extends CharacterBody3D
class_name Alive



signal Died(_Who: Node3D)
signal Hurt(Damage: float)

@export_category("Prefrences")
@export var CanRespawn: bool = true
@export var RespawnPos: Vector3 = Vector3(0,15,0)
@export var RespawnTime: float = 1.5
@export var UseNoticableOverride: bool = true
@export var VisibilityOverride: int = 3
@export var NoiseOverride: int = 3
@export_category("Properties")
@export var Health: float = 100.0
@export var MaxHealth: float = 100.0
@export var TeamColor: Color = Color.RED
@export_category("Nodes")
@export var RespawnSoundPlayer: AudioStreamPlayer3D
@export_category("Resources")
@export var RespawnAudio: AudioStream

var CurrentNoise: int = 1
var CurrentVisibility: int = 1
var Noticability: int = 1

var IsDead: bool = false

var UserTeam = Team.new()



func _enter_tree() -> void:
	if not is_in_group("Alive"):
		add_to_group("Alive")
	
	UserTeam.Properties.set("color",TeamColor)
	#print("Set COlor to ", UserTeam.Properties.get("color"))
	
	#RespawnPos += global_position
	if RespawnPos == Vector3(0,15,0):
		RespawnPos = global_position



func _process(_delta: float) -> void:
	if UseNoticableOverride:
		CurrentNoise = NoiseOverride
		CurrentVisibility = VisibilityOverride
	Noticability = CurrentNoise + CurrentVisibility
	
	if Health <= 0.0 and not IsDead:
		Death()



@rpc("any_peer","call_local")
func TakeDamage(Damage: float):
	Health -= Damage
	Hurt.emit(Damage)



@rpc("any_peer","call_local")
func Death():
	IsDead = true
	Died.emit(self)
	#if Global.UseDebug:
		#print(self, " Died!!")
	await get_tree().create_timer(RespawnTime).timeout
	if CanRespawn:
		if IsDead:
			ResetValues()
	else:
		queue_free()



@rpc("any_peer","call_local")
func ResetValues():
	Health = MaxHealth
	global_transform.origin = RespawnPos
	velocity = Vector3.ZERO
	rotation = Vector3(0,0,0)
	global_position = RespawnPos
	#await RespawnAudioStream.finished
	RespawnSoundPlayer.stream = RespawnAudio
	set_process(true)
	set_physics_process(true)
	#if Global.UseDebug:
		#print(self, " Reset!")
		#print(self, " Can Process: ", can_process())
	IsDead = false
