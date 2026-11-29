extends Node3D
class_name Element



@export var Temperature: float = 24.0

var CurrentTemperature: float = Temperature



func SetTemprature(Temp: float):
	Temperature = Temp
	CurrentTemperature = lerp(CurrentTemperature, Temperature, 0.25 * (Temperature / 10))
