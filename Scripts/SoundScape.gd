extends Area3D
class_name SoundScape



@export var AmbientLoop: AudioStream



func _ready() -> void:
	body_entered.connect(Touched)



func Touched(_Body: Node3D):
	if _Body is Player:
		_Body.AmbientPlayer.playing = false
		_Body.AmbientPlayer.stream = AmbientLoop
		_Body.AmbientPlayer.play()
		#while _Body.AmbientPlayer.volume_linear != 0.95:
		_Body.AmbientPlayer.volume_linear = lerp(_Body.AmbientPlayer.volume_linear, 1.0, get_process_delta_time() * 0.1)
