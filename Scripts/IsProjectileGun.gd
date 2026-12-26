extends RigidBody3D
class_name IsProjectileGun



@export_category("Enabled?")
@export var Enabled: bool = false
@export_category("Properties: ")
@export_enum("Semi", "Auto", "Safety") var FirerateEnum
@export var Firerate: String = "Semi"
@export var RPM: float = 420 #This is not realistic, because it is inverted.... ':[
@export var BulletAmount: int = 8
@export var Spread: Vector2 = Vector2(0.25, 0.25)
@export var Ammo: int = 15 ## MAKE AMMO AN ARRAY!!!
@export var AmmoArray: Array[PackedScene] = [] ## The Ammo from multiple instances of a gun stack here..
@export var FullMag: int = 15
@export var ReloadTime: float = 0.75
@export var CanSwitchFR: bool = true
@export var IsBlowback: bool = false
@export var CanPump: bool = false
@export var PumpAmount: int = 1
@export var MaxPump: int = 4
@export var PumpTime: float = 0.1
@export var AltReloadText: String = "-"
@export var UseAltReloadText: bool = false
@export var BottomlessMag: bool = false
@export var UseResivoir: bool = false
@export var ResivoirAmmo: int = 0
@export var EjectionForce: float = 5.0
@export var UseShells: bool = false
@export var Recoil: float = 2.5
@export var FireForce = 1
@export_category("Assets: ")
@export var ProjPreload: PackedScene = preload("res://Scenes/Items/Weapons/Firearms/Ammunition/Pellets/45ACPPellet.tscn")
@export var MagPreload: PackedScene = preload("res://Scenes/Items/Weapons/Firearms/Ammunition/Clipazines/45ACPMag.tscn")
@export var CasingPreload: PackedScene = preload("res://Scenes/Items/Weapons/Firearms/Ammunition/Casings/45ACPCartrige.tscn")
@export var ItemID: String = "USPM"
@export_category("Nodes: ")
@export var ShootSound: AudioStreamPlayer3D #= $"../Shoot"
@export var ReloadSound: AudioStreamPlayer3D #= $"../Reload"
@export var EmptySound: AudioStreamPlayer3D #= $"../Empty"
@export var PumpSound: AudioStreamPlayer3D

@export var MuzzleFlashSprite: AnimatedSprite3D #= %sprite1
@export var MuzzleFlashLight: SpotLight3D #= $"../MeshInstance3D/Marker3D/sprite1/SpotLight3D"

@export var AmmoLabel: Label3D #= %Ammo
@export var FRLabel: Label3D #= %FireRate
@export var ExtraLabel: Label3D
@export var ResivoirLabel: Label3D

@export var ProjectilePosMarker: Marker3D #= %Marker3D
@export var MagPosMarker: Marker3D #= %AmmoMarker
@export var EjectionPortMarker: Marker3D

@export var Collider: CollisionShape3D

@export var Collect: CollectComponent

@export var AnimPlayer: AnimationPlayer

var Spawner: Node3D = Global.ProjectileSpawner #@export 
var IsReloading: bool = false
var CanFire: bool = true
#var IsHeld: bool = false
var Parent
var WeaponItem
var User: Node3D = null



func _ready() -> void:
	Parent = get_parent()
	
	if ItemID != "":
		WeaponItem = ItemDatabase.get_item(ItemID)
		if Collect:
			Collect.CollectableItemID = ItemID
		#if WeaponItem.special_value_1 != []:
		if User != null:
			if WeaponItem.special_value_1.is_typed():
				AmmoArray = WeaponItem.special_value_1
	#print("Gun ready!!")
	
	Ammo = AmmoArray.size() - 1
	
	if User != null:
		#if User.is_in_group("Alive"):
			#Enable(true)
			#SetUser(null)
			#print("Tis an NPC") # NPCs are a null User
		if not User.is_in_group("Player") and not User.is_in_group("Alive"):#User == null:
			Enable(false)
			#print("AAAAAAAAAAAAAAAAAAAAAAAA")
		
		#elif User.is_class("Player") or User.is_class("BaseNPC"):
			#Enable(true)



func _process(_delta: float) -> void:
	#if Parent != null:
	
	if Enabled:
		if User != null:
			if User.is_in_group("Player"):
				if User.is_multiplayer_authority():
					if not User.InputBlocked:
						
						#print("Gun MP Auth: ", get_multiplayer_authority())
						
						
						
						if Ammo < 0:
							Ammo = 0
						elif Ammo > FullMag:
							Ammo = FullMag - 1
						
						if AmmoArray.size() > FullMag:
							AmmoArray.pop_back() 
						
						if Ammo -1 > AmmoArray.size():
							Ammo = AmmoArray.size()
							#print("Ammo was too big. ", AmmoArray)



						# Ammo Counter
						if IsReloading == false:
							AmmoLabel.text = str(Ammo,"/",FullMag)
						elif IsReloading == true:
							if !UseAltReloadText:
								AmmoLabel.text = "Reloading"
							else:
								AmmoLabel.text = AltReloadText
						
						## Firerate label
						if CanSwitchFR:
							FRLabel.text = str(Firerate)

						## Input Recognition
						
						if Enabled:
							## Shoot
							if CanFire:
								if Input.is_action_just_pressed("LMB") and not IsReloading:
									ShootBullet.rpc(Firerate)
								elif Input.is_action_pressed("LMB") and Firerate == "Auto" and not IsReloading:
									ShootBullet.rpc(Firerate)
							
							## Pump
							if CanPump and PumpAmount < 4:
								if Input.is_action_just_pressed("RMB") and Firerate != "Safety":
									Pump()
									#CanFire = true
							
							## Reload
								if Input.is_action_just_pressed("Reload") and Firerate != "Safety" and Ammo < FullMag:
									Reload()
							
							else:
								if Input.is_action_just_pressed("Reload") and Firerate != "Safety" and Ammo < FullMag:
									Reload()
								
							## Firerate Switching
							if Input.is_action_just_pressed("SwitchFiremode") and Firerate == "Semi" and CanSwitchFR == true:
								Firerate = "Auto"
							elif Input.is_action_just_pressed("SwitchFiremode") and Firerate == "Auto" and CanSwitchFR == true:
								Firerate = "Safety"
							elif Input.is_action_just_pressed("SwitchFiremode") and Firerate == "Safety" and CanSwitchFR == true: #FirerateEnum.size()
								Firerate = "Semi"
					
						if Collect:
							Collect.Enabled = !Enabled



func Reload():
	IsReloading = true
	ReloadSound.play()
	if MagPreload != null:
		if MagPosMarker.get_child_count() > 0:
			MagPosMarker.remove_child(MagPosMarker.get_child(0))
		
		var EmptyMag = MagPreload.instantiate()
		if Global.ProjectileSpawner != null:
			Global.ProjectileSpawner.add_child(EmptyMag,true)
		EmptyMag.global_transform = MagPosMarker.global_transform
		
		var FullMagInst = MagPreload.instantiate()
		MagPosMarker.add_child(FullMagInst, true)
		FullMagInst.freeze = true
		FullMagInst.global_transform = MagPosMarker.global_transform
		FullMagInst.process_mode = Node.PROCESS_MODE_DISABLED
	await get_tree().create_timer(ReloadTime).timeout
	if not UseResivoir:
		#Ammo = FullMag
		for i in 12:
			AmmoArray.append(ProjPreload)
			#print("AA.size() ", AmmoArray.size())
		Ammo = AmmoArray.size() - 1
	else:
		if ResivoirAmmo >= FullMag:
			ResivoirAmmo -= FullMag
			Ammo = FullMag - 1
		else:
			Ammo = ResivoirAmmo - 1
			ResivoirAmmo -= ResivoirAmmo
	if User != null:
		WeaponItem.special_value_1 = AmmoArray
	IsReloading = false

func Pump():
		IsReloading = true
		PumpSound.play()
		await get_tree().create_timer(PumpTime).timeout
		if PumpAmount < 4:
			PumpAmount += 1
			if Ammo > 0:
				EjectCasing.rpc()
		PumpAmount = clamp(PumpAmount, 1, MaxPump)
		CanFire = true
		IsReloading = false
		#print("Can Fire: ", CanFire, "\n Pump Amount: ", PumpAmount)



@rpc("any_peer","call_local")
func EjectCasing():
	var Casing: Node3D = CasingPreload.instantiate()
	Global.ObjectSpawner.add_child(Casing, true)
	Casing.global_position = EjectionPortMarker.global_position
	var Force: Force3D = Force3D.new()
	Casing.add_child(Force,true)
	Force.Velocity = Vector3(0.0,0.0,-1.0)
	Force.F = randf_range(EjectionForce / Casing.mass, EjectionForce + 1.0 / Casing.mass)
	Casing.global_basis = EjectionPortMarker.global_basis
	Force.SetupFinished.emit()
	#Force.Move()



@rpc("any_peer","call_local")
func ShootBullet(CurrentFirerate: String):
	if CanFire:
		if CurrentFirerate != "Safety":
			if Ammo > 0:# and Ammo <= FullMag +1:
				if AmmoArray[Ammo - 1] != null:
					CanFire = false
					for i in (BulletAmount * PumpAmount):
						#var Proj = ProjPreload.instantiate()
						var Proj: Node3D = AmmoArray[Ammo-1].instantiate()
						
						Global.ProjectileSpawner.add_child(Proj,true)
						
						Proj.global_transform = ProjectilePosMarker.global_transform
						Proj.global_rotation += Vector3(randf_range(-Spread.x,Spread.x) * 0.15, randf_range(-Spread.y,Spread.y) * 0.15, 0)
						Proj.global_position += Vector3(randf_range(-Spread.x,Spread.x) * 0.15, randf_range(-Spread.y,Spread.y) * 0.15, 0)
						
						if Proj.has_method("Hit"):
							Proj.ShootForce = FireForce * PumpAmount
						
						#await get_tree().create_timer(0.001).timeout
						
					if CanPump == true:
						CanFire = false
						PumpAmount = 1
						
					if not CanPump:
						for i in BulletAmount * PumpAmount:
							EjectCasing.rpc()
					#else:
						#EjectCasing.rpc()
					
					if !BottomlessMag:
						if CanPump:
							Ammo -= (1 * PumpAmount)
							for i in 1 * PumpAmount:
								AmmoArray.pop_at(Ammo)
							if Ammo < 0:
								Ammo = 0
						else:
							Ammo -= 1
							AmmoArray.pop_at(Ammo)
						if User != null:
							WeaponItem.special_value_1 = AmmoArray
						
						if User != null:
							#print("WAW")
							if get_parent()!= null:
								#print("WAM")
								if get_parent().is_in_group("Holding"):
									#print("BAM!")
									if get_parent().PlayerNode.FPCamera.rotation_degrees.x + Recoil <= 90:
										get_parent().PlayerNode.FPCamera.rotation_degrees.x = lerp(get_parent().PlayerNode.FPCamera.rotation_degrees.x, get_parent().PlayerNode.FPCamera.rotation_degrees.x + (Recoil / get_parent().PlayerNode.Strength), 0.75)
						
						ShootSound.play()
						MuzzleFlashSprite.play("default")
						MuzzleFlashLight.visible = true
						if AnimPlayer:
							AnimPlayer.play("Fire")
							if IsBlowback and Ammo > 0:
								AnimPlayer.play("Rack")
						if CurrentFirerate == "Auto":
							await get_tree().create_timer(60/RPM).timeout
						elif CurrentFirerate == "Semi":
							await get_tree().create_timer(0.1).timeout
						MuzzleFlashLight.visible = false
						if not CanPump:
							CanFire = true
			else:
				Ammo = 0
				EmptySound.play()
				print(AmmoArray)
		
		
		
	else:
		EmptySound.play()
	
	#print("Ammo: ", Ammo, " User: ", User, " Enabled: ", Enabled, " CanFire: ", CanFire)



func SetUser(NewUser: Node3D):
	User = NewUser
	if NewUser != null:
		if not NewUser.is_class("BaseNPC") or NewUser.is_class("Player"):
			set_multiplayer_authority(User.multiplayer.get_unique_id())
	else:
		Ammo = 0
		AmmoArray = []
	print("NewUser: ", User)



func Enable(On: bool = false) -> bool:
	Enabled = On
	#print("User: ", User)
	if Enabled == false:
		User = null
	if Collect:
		Collect.Enabled = !On
	if is_class("RigidBody3D"):
		freeze = Enabled
		Collider.disabled = On
	return Enabled
