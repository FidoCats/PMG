extends Node



signal TimeAdvance(H: int, M: int)
signal TimeChange(H: int, M: int)
signal CycleChange(NewCycle: Cycles)
signal WeatherChange(NewWeather: int)

enum Cycles {Morning = 0, Day = 1, Evening = 2, Night = 3}
var CurrentCycle: Cycles = 0 as Cycles
var Weather: Array[String] = ["None", "Fog", "Rain", "Downpour"]
var CurrentWeather: String = Weather[0]
var Minutes: int = 5
var Hours: int = 59



func _ready() -> void:
	TimeChange.connect(UpdateCheck)



@rpc("any_peer","call_local")
func AddTime(H: int = 0 , M: int = 1):
	Hours += H
	Minutes += M
	if Minutes > 59:
		Minutes = 0
		Hours += 1
	if Hours > 23:
		Minutes = 0
		Hours = 0
	TimeAdvance.emit(H,M)
	TimeChange.emit(Hours, Minutes)
	#print(Hours,":",Minutes)



@rpc("any_peer","call_local")
func SetTime(H: int = 0, M: int = 0):
	Hours = H
	Minutes = M
	TimeChange.emit(Hours, Minutes)
	print("Time set to ",Hours,":",Minutes)



func UpdateCheck(H,M):
	match H:
		6:
			ChangeCycle.rpc(Cycles.Morning)
		12:
			ChangeCycle.rpc(Cycles.Day)
		18:
			ChangeCycle.rpc(Cycles.Evening)
		23:
			ChangeCycle.rpc(Cycles.Night)
	
	#print("Updated!!!")



@rpc("any_peer","call_local")
func ChangeCycle(DesiredCycle: Cycles):
	CurrentCycle = DesiredCycle
	CycleChange.emit(CurrentCycle)
	#if CurrentCycle == Cycles.Morning:
	print(CurrentCycle," ",Cycles.Morning)
	ChangeWeather(Weather.pick_random())


@rpc("any_peer","call_local")
func ChangeWeather(DesiredWeather: String):
	CurrentWeather = DesiredWeather
	WeatherChange.emit(CurrentWeather)
	print("It is now ", CurrentWeather)
