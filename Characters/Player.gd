extends CharacterBody3D
class_name Player



signal Died(_Who: Node3D)

@export_category("Nodes")
@export var nickname: Label3D# = $PlayerNick/Nickname
@export var UI: Control# = $UI

@export var FPCamera: Camera3D# = $FPCamera
@export var CamOffset: Node3D
@export var LookAtRay: LookAtRayCast# = $FPCamera/LookingAt
@export var HoldingNode: Holding #= $FPCamera/Holding
@export var UnderRay: UnderRayCast# = $Under
@export var AboveRay: AboveRayCast# = $Above
@export var InfrontRay: InfrontRayCast# = $Infront
@export var LeftRay: RayCast3D
@export var RightRay: RayCast3D
@export var TPCamera: Camera3D# = $FPCamera/SpringArmOffset/SpringArm3D/TPCamera
@export var SpringArm: SpringArm3D# = $FPCamera/SpringArmOffset/SpringArm3D
@export var BaseCollisionShape: CollisionShape3D #= $BaseCollisionShape
@export var CrouchCollisionShape: CollisionShape3D# = $CrouchCollisionShape3D
@export var MainMesh: MeshInstance3D# = $MainMesh
@export var ParryArea: Area3D# = $FPCamera/ParryArea
@export var ParryMesh: MeshInstance3D# = $FPCamera/ParryArea/MeshInstance3D
@export var DeathScreen: Panel# = $UI/DeathScreen
@export var InventoryNode: InventoryPanel

@export_category("Assets")

## Audio
@export var RespawnAudioStream: AudioStreamPlayer3D# = $Respawn
@export var DeathSound = preload("res://Stuff/Sounds/8bitAhh.ogg")
@export var RespawnSound = preload("res://Stuff/Sounds/roblox old sounds bass.wav")
@export var MovementAudioPlayer: AdvancedAudioPlayer3D
@export var FootstepPlayer: AdvancedAudioPlayer3D
@export var FootstepSound: AudioStream = preload("res://Stuff/Sounds/weapon_footstep1.wav")
@export var AmbientPlayer: AudioStreamPlayer3D

## Throwable stuff
@export var GrenadePreload = preload("res://Scenes/Items/Throwables/grenade.tscn")
@export var BallArray: Array[PackedScene] = [preload("res://Scenes/Spawnables/small_blue_ball.tscn"),preload("res://Scenes/Spawnables/small_green_ball.tscn"),preload("res://Scenes/Spawnables/small_red_ball.tscn"),preload("res://Scenes/Spawnables/small_yellow_ball.tscn")]



#var player_inventory: PlayerInventory
var UserInventory: Inventory

## Prefrences (@export)
#@export_category("Objects: ")
#@export var _body: Node3D = null
#@export var _spring_arm_offset: Node3D = null

@export_category("Player Model Stuff: ")
#@export_enum("Felmitt", "Canire", "Aviamn") var Species: int = 1

@export var FelmittModel: Mesh
@export var CaenireModel: Mesh
@export var AviamnnModel: Mesh

#@export var UseColorOverride: bool = true
@export var ColorOverride: Color = Color(0,0,255,0.5)

#@onready var _bottom_mesh: MeshInstance3D = get_node("3DGodotRobot/RobotArmature/Skeleton3D/Bottom")
#@onready var _chest_mesh: MeshInstance3D = get_node("3DGodotRobot/RobotArmature/Skeleton3D/Chest")
#@onready var _face_mesh: MeshInstance3D = get_node("3DGodotRobot/RobotArmature/Skeleton3D/Face")
#@onready var _limbs_head_mesh: MeshInstance3D = get_node("3DGodotRobot/RobotArmature/Skeleton3D/Llimbs and head")

## Movement Stuff
@export var BaseSpeed: float = 7.50
@export var RunSpeed: float = 10.0
@export var CrouchSpeed: float = 2.5
@export var JumpVelocity: float = 4.5
@export var SlideStartSpeed: float = 12.5
@export var SlideEndSpeed: float = 0.1#2.0
@export var DiveStartSpeed: float = 17.5
@export var DiveEndSpeed: float = 15.0
@export var WallRunSpeed: float = 10.5
@export var CrouchFov: float = 5.0
@export var RunFov: float = 12.5
@export var DiveFov: float = 22.5
@export var SlideFov: float = 25.0
@export var WalkNoise: int = 3
@export var WalkVisibility: int = 2
@export var CrouchNoise: int = 0
@export var CrouchVisibility: int = 1
@export var JumpNoise: int = 3
@export var RunNoise: int = 5
@export var DiveNoise: int = 7
@export var SlideNoise: int = 7
@export var LedgeGrabNoise: int = 3

var Speed: float = BaseSpeed
var CurrentSpeed: float = 0.0
var SpeedMultiplier: float = 1.0
var Weight: float = 1

@export var Strength: float = 2
@export var ParryDamage: float = 10.0
@export var ParryReward: float = 2.5
@export var ParryForce: float = 15.0
var ParryBody: Node3D = null

var SetFov: float
var Fov: float
var CurrentFov: float

var BobAmount: float = 0.0
var BobIndex: float = 0.0

var CurrentNoise: int
var CurrentVisibility: int
var Noticability: int
var IsHiding: bool = false
var IsSilent: bool = false

var CanMove: bool = true
var IsWalking: bool = true
var IsJumping: bool = false
var IsCrouching: bool = false
var IsSliding: bool = false
var IsDiving: bool = false
var IsClinging: bool = false
var IsQuickFalling: bool = false
var CanCling: bool = true
var IsWallRunning: bool = true
var CanWallJump: bool = true
var CanParry: bool = true
var IsFlying: bool = false



## Others
@export_category("Propreties")
@export var MaxHealth: float = 100.0
@export var Health: float = MaxHealth # (Add Multilimb one later)
@export var MinCameraPos: int = 0
@export var CameraPos: int = 0
@export var MaxCameraPos = 15
@export var Jumps: int = 2
@export var MaxJumps: int = 2
@export var WallJumps: int = 4
@export var MaxWallJumps: int = 4
@export var InteractCoolDown: float = 0.5
@export var InteractDistance: float = -3.0
@export var CanInteract: bool = true
@export var RespawnTime: float = 5.0
@export var JumpCharge: float = 0
@export var MaxSlopeAngle: float = 45.0



var HandsOccupied: bool = false

var SpringArmBaseLength: float

#var ObjectDistance: float = 2.5

var RespawnPos = Vector3(0, 7.5, 0)
var Gravity: Vector3#ProjectSettings.get_setting("physics/3d/default_gravity")
var DesiredGravity: Vector3 = Gravity
var GravityMultiplier: float = 1.0

var InputBlocked: bool = false

var Throwable: int = 0
var CanThrowThrowable = true

var IsDead: bool = false

var PeerList

var Parent: Node3D

var IsRagdolled: bool = false

var UserTeam = Team.new()

var Direction: Vector3 = Vector3.ZERO



enum SpeciesEnum { Felmitt }#, Canire, Aviamn }



func _enter_tree():
	set_multiplayer_authority(str(name).to_int())
	#$FPCamera/SpringArmOffset/SpringArm3D/Camera3D.current = is_multiplayer_authority()
	
	if FPCamera and TPCamera:
		if CameraPos == 0:
			FPCamera.current = is_multiplayer_authority()
		else:
			TPCamera.current = is_multiplayer_authority()
	
		SetFov = 90.0 #FPCamera.fov # It somehow sets itself to 0.0 and i dunno why... -Fido :[
		#print("SetFov: ", SetFov)
		#print("das teh FOV")
		Fov = SetFov
		CurrentFov = Fov
		FPCamera.fov = Fov
		TPCamera.fov = Fov



func _unhandled_input(event: InputEvent) -> void:
	if is_multiplayer_authority():
		if !InputBlocked:
			if event is InputEventMouseMotion:
				if CameraPos == 0 or Input.is_action_pressed("RMB") and CameraPos > 0:
					if not IsSliding and not IsDiving: 
						rotation_degrees.y -= event.screen_relative.x * 0.25 * Global.Sensitivity
						if not IsFlying:
							FPCamera.rotation_degrees.x -= event.screen_relative.y * 0.25 * Global.Sensitivity
							FPCamera.rotation_degrees.x = clamp(FPCamera.rotation_degrees.x,-90,90)
						else:
							rotation_degrees.x -= event.screen_relative.y
					if IsSliding or IsDiving: 
						FPCamera.rotation_degrees.y -= event.screen_relative.x * 0.25 * Global.Sensitivity
						#$FPCamera.rotation_degrees.y = clamp($FPCamera.rotation_degrees.y, -110, 110)
						FPCamera.rotation_degrees.x -= event.screen_relative.y * 0.25 * Global.Sensitivity
						FPCamera.rotation_degrees.x = clamp(FPCamera.rotation_degrees.x,-90,90)
			
			if CameraPos == 0:
				FPCamera.current = is_multiplayer_authority()
			else:
				TPCamera.current = is_multiplayer_authority()



func _ready():
	Parent = get_parent()
	Gravity = Vector3(0,9.8,0) * GravityMultiplier
	DesiredGravity = Gravity
	
	RespawnPos = global_position + Vector3(randf_range(0.0,Network.SpawnRadius),RespawnPos.y,randf_range(0.0,Network.SpawnRadius))
	
	#add_user_signal("Noticable")
	
	ParryArea.body_entered.connect(ParryAreaEntered)
	ParryArea.body_exited.connect(ParryAreaExited)
	
	
	
	var is_local_player = is_multiplayer_authority()
	var local_client_id = multiplayer.get_unique_id()

	SpringArmBaseLength = SpringArm.spring_length

	if Global.UseDebug:
		print("Debug: Player ", name, " ready - authority: ", get_multiplayer_authority(), ", local client: ", local_client_id, ", is_local: ", is_local_player)

	if is_local_player:
		UserInventory = Inventory.new()

	#if is_local_player: ## THIS IS THE OLD INVENTORY SYSTEM
	#	player_inventory = PlayerInventory.new()
	#	#_add_starting_items()
	#elif multiplayer.is_server():
	#	player_inventory = PlayerInventory.new()
	#	#_add_starting_items()
	#else:
	#	if get_multiplayer_authority() == local_client_id:
	#		request_inventory_sync.rpc_id(1)
	#
	#player_inventory.Changed.connect(UpdateInventory)
	
	ResetValues()



func _process(_delta):
## Stuff that needs to always process
	if Health <= 0.0 and not IsDead:
		Health = 0.0
		Death()
		$UI/HUD/SpeedPanel/CurrentAction.text = str("Action:","\n","Dead :P")
	
	if IsHiding:
		CurrentVisibility = 0
	if IsSilent:
		CurrentNoise = 0
	
	
	SetFov = 90.0 ## Remove after fixing 0.0 issue
	
	
	
	if not is_multiplayer_authority(): return
	
	
	
## Setters, Getters
	if is_multiplayer_authority():
		AboveRay.position.y = CamOffset.position.y - 0.5
		PeerList = multiplayer.get_peers()
		Global.FPCamera = FPCamera
		#Global.ObjectDistance = ObjectDistance

	$MutlipartBody.visible = IsRagdolled
	CanMove = !IsRagdolled
	#if IsRagdolled == true:
		#position = $MutlipartBody/Skeleton3D/Botom.position
		#$UI/HUD/SpeedPanel/CurrentAction.text = str("Action:","\n","Ragdolling")
	#else:
		#$MutlipartBody/Skeleton3D/Botom.position = position
		#$MutlipartBody/Skeleton3D/Botom.rotation = rotation
		#$MutlipartBody/Skeleton3D/Botom.rotation = Vector3.ZERO
		#$MutlipartBody/Skeleton3D/Botom/Chest.rotation = Vector3.ZERO
		#$MutlipartBody/Skeleton3D/Botom/Face.rotation = Vector3.ZERO
		#$MutlipartBody/Skeleton3D/Botom/Head.rotation = Vector3.ZERO
		#$MutlipartBody/Skeleton3D/Botom/LegL.rotation = Vector3.ZERO
		#$MutlipartBody/Skeleton3D/Botom/LegR.rotation = Vector3.ZERO
		#$MutlipartBody/Skeleton3D/Botom/ArmL.rotation = Vector3.ZERO
		#$MutlipartBody/Skeleton3D/Botom/ArmR.rotation = Vector3.ZERO
		#
	#
	#$MainMesh.visible = !IsRagdolled
	#
	#$MutlipartBody/Skeleton3D/Botom.freeze = !IsRagdolled
	#$MutlipartBody/Skeleton3D/Botom/Chest.freeze = !IsRagdolled
	#$MutlipartBody/Skeleton3D/Botom/Face.freeze = !IsRagdolled
	#$MutlipartBody/Skeleton3D/Botom/Head.freeze = !IsRagdolled
	#$MutlipartBody/Skeleton3D/Botom/LegL.freeze = !IsRagdolled
	#$MutlipartBody/Skeleton3D/Botom/LegR.freeze = !IsRagdolled
	#$MutlipartBody/Skeleton3D/Botom/ArmL.freeze = !IsRagdolled
	#$MutlipartBody/Skeleton3D/Botom/ArmR.freeze = !IsRagdolled
	#$MutlipartBody/Skeleton3D/Botom/CollisionShape3D.disabled = !IsRagdolled
	#$MutlipartBody/Skeleton3D/Botom/Chest/CollisionShape3D.disabled = !IsRagdolled
	#$MutlipartBody/Skeleton3D/Botom/Face/CollisionShape3D.disabled = !IsRagdolled
	#$MutlipartBody/Skeleton3D/Botom/Head/CollisionShape3D.disabled = !IsRagdolled
	#$MutlipartBody/Skeleton3D/Botom/LegL/CollisionShape3D2.disabled = !IsRagdolled
	#$MutlipartBody/Skeleton3D/Botom/LegR/CollisionShape3D.disabled = !IsRagdolled
	#$MutlipartBody/Skeleton3D/Botom/ArmL/CollisionShape3D2.disabled = !IsRagdolled
	#$MutlipartBody/Skeleton3D/Botom/ArmR/CollisionShape3D.disabled = !IsRagdolled

## Basic ifs
	#if CurrentSpeed > BaseSpeed + 0.1 and not is_on_floor_only() and not IsSliding and not IsDiving and not IsWallRunning:
		#CanMove = false
	#if is_on_floor() and not CanMove or is_on_wall() and not CanMove:
		#CanMove = true
	
	## "PLEASE REMOVE THIS!!" ##
	#is_on_slope()
	#print(rad_to_deg(floor_max_angle))
	
	
	
	if is_on_floor() and not Input.is_action_pressed("Jump") and not Input.is_action_pressed("Crouch"):
		await get_tree().create_timer(0.5).timeout
		JumpCharge = 0.0
	
	#if IsSliding and CurrentSpeed <= 1.0:
	#	UnCrouch() ## ADD / REMOVE IDK YET..
	
	if not IsCrouching and not IsSliding and AboveRay.Above == null and CurrentSpeed <= 0.25:
		UnCrouch()
	
	Noticability = CurrentNoise + CurrentVisibility
	
	#if $UI/HUD/Blood.modulate != Color(1,1,1,0):
		#$UI/HUD/Blood.modulate = lerp(Color(1,1,1,1),Color(1,1,1,0.0),0.25)
		#print($UI/HUD/Blood.modulate)
	
	#if CurrentFov != Fov:           VVV / (Weight * 0.95)
	CurrentFov = lerp(CurrentFov, Fov * SpeedMultiplier, 0.1)
	FPCamera.fov = CurrentFov
	TPCamera.fov = CurrentFov
	## remove later
	#print("Fov: ", Fov,", CurrentFov: ", CurrentFov,", FPCameraFov: ", FPCamera.fov,", SetFov: ",SetFov)

	if IsWalking and not IsSliding and not IsCrouching and not IsDiving:
	
		## Reset
		if CurrentSpeed <= 0.5: # and CurrentNoise >= WalkNoise:
			CurrentNoise = 1
			CurrentVisibility = 1
			CurrentFov = SetFov
			if is_on_floor():
				$UI/HUD/SpeedPanel/CurrentAction.text = str("Action:","\n","Standing")
		elif CurrentSpeed <= 0.5 and CurrentNoise >= WalkNoise:
			$UI/HUD/SpeedPanel/CurrentAction.text = str("Action:","\n","Walking")
		
		
		## Get out of seats and such
		if is_on_floor() and Input.is_action_just_pressed("Jump") and CanMove == false:
			CanMove = true
			rotation_degrees = Vector3(0,0,0)
			CamOffset.rotation_degrees = Vector3(0,0,0)
	
	
	
	## Camera Effects
	#var MovementDirection: Vector3 = velocity * transform.basis
	##if MovementDirection != Vector3.ZERO:
	#if MovementDirection.z != 0:
		#CamOffset.rotation.z += -MovementDirection.x * 0.0015 #move_toward(CamOffset.rotation.z, -MovementDirection.x * 0.0015, _delta)
		#CamOffset.rotation.z = clamp(CamOffset.rotation.z, -15, 15)
	#else:
		#CamOffset.rotation.z = move_toward(CamOffset.rotation.z, 0.0, _delta)
	#
	##if MovementDirection.y != 0.0:
		##CamOffset.rotation.x += MovementDirection.y * 0.0005
		###CamOffset.rotation.x = clamp(CamOffset.rotation.x, 10, 10)
		
	



## Other Inputs
	if not InputBlocked:
		if Input.is_action_just_pressed("WheelUp"):
			Global.ObjectDistance += 0.25
			if Global.ObjectDistance > -LookAtRay.target_position.z:
				Global.ObjectDistance = - LookAtRay.target_position.z
			$UI/Cursor/Tip.text = str(Global.ObjectDistance)
			await get_tree().create_timer(0.25).timeout
			$UI/Cursor/Tip.text = ""
		if Input.is_action_just_pressed("WheelDown"):
			Global.ObjectDistance -= 0.25
			if Global.ObjectDistance < 0.25:
				Global.ObjectDistance = 0.25
			$UI/Cursor/Tip.text = str(Global.ObjectDistance)
			await get_tree().create_timer(0.25).timeout
			$UI/Cursor/Tip.text = ""
		
		if Input.is_action_just_pressed("MouseLock"):
			if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			elif Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
		if Input.is_action_just_pressed("KillBind"):
			TakeDamage(randf_range(0.1,100.0))
	
		if Input.is_action_just_pressed("Ragdoll"):
			$MutlipartBody.position = position
			CameraPos = 1
			IsRagdolled = !IsRagdolled
	
		if Input.is_action_just_pressed("Camera+"):
			CameraPos += 1
			CameraPos = clamp(CameraPos, MinCameraPos, MaxCameraPos)
			if CameraPos > 0:
				SpringArm.spring_length = lerp(SpringArm.spring_length, SpringArmBaseLength * CameraPos, 1)
			else:
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			if Global.UseDebug:
				print(CameraPos)
		if Input.is_action_just_pressed("Camera-"):
			CameraPos -= 1
			CameraPos = clamp(CameraPos, MinCameraPos, MaxCameraPos)
			if CameraPos > 0:
				SpringArm.spring_length = lerp(SpringArm.spring_length, SpringArmBaseLength * CameraPos, 1)
			else:
				SpringArm.rotation_degrees = Vector3(0.0,0.0,0.0)
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			if Global.UseDebug:
				print(CameraPos)
		if Input.is_action_just_pressed("CameraReset"):
			CameraPos = 0
			SpringArm.rotation_degrees = Vector3(0.0,0.0,0.0)
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		
		if Input.is_action_just_pressed("Fly"):
			Fly()
	
		if Input.is_action_just_pressed("Inventory"):
			InventoryNode.visible = !InventoryNode.visible
			if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			elif Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	
	
	if IsDead and Input.is_action_just_pressed("LMB"):
		#ResetCharacter()
		ResetValues()
	
	if Input.is_action_just_pressed("Chat") and not InputBlocked:
		InputBlocked = true 
	elif Input.is_action_just_pressed("Chat") and InputBlocked:
		InputBlocked = false
	
	
	
	## Throwables
		if Input.is_action_pressed("Throwable") and CanThrowThrowable:
			match Throwable:
				0:
					CanThrowThrowable = false
					var Grenade: Node3D = GrenadePreload.instantiate()
					Global.ProjectileSpawner.add_child(Grenade, true)
					#Grenade.global_basis = $FPCamera/Holding.global_basis
					#Grenade.global_position = $FPCamera/Holding.global_position
					#Grenade.global_rotation = $FPCamera.global_rotation
					#Grenade.global_transform.origin = $FPCamera/Holding.global_position
					#Grenade.transform = $FPCamera/Holding.global_transform
					#Grenade.global_basis = $FPCamera/Holding.global_basis
					Grenade.global_transform = HoldingNode.global_transform
					await get_tree().create_timer(1.0).timeout
					CanThrowThrowable = true
				1:
					CanThrowThrowable = false
					var BallChooser: PackedScene = BallArray[randi_range(0,2)]
					var Ball: Node3D = BallChooser.instantiate()
					Global.ProjectileSpawner.add_child(Ball, true)
					Ball.transform = HoldingNode.global_transform
					Ball.global_basis = HoldingNode.global_basis
					await get_tree().create_timer(0.5).timeout
					CanThrowThrowable = true
				2:
					CanThrowThrowable = false
					var BallChooser: PackedScene = BallArray[randi_range(0,2)]
					var Ball: Node3D = BallChooser.instantiate()
					Global.ProjectileSpawner.add_child(Ball,true)
					Ball.transform = HoldingNode.global_transform
					Ball.global_basis = HoldingNode.global_basis
					CanThrowThrowable = true
		if Input.is_action_just_pressed("SwitchThrowable"):
			if Throwable <= 2 and Throwable >= 0:
				Throwable += 1
			else:
				Throwable = 0







## Pause Menu
	if Input.is_action_just_pressed("ui_cancel") and %Menu.visible == false:
		%Menu.visible = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		InputBlocked = true
	elif Input.is_action_just_pressed("ui_cancel") and %Menu.visible == true:
		%Menu.visible = false
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		InputBlocked = false



func _physics_process(delta):
	if not is_multiplayer_authority(): return

	#print("PVel: ", velocity)

	#var current_scene = get_tree().get_current_scene()
	#if current_scene and is_on_floor():
		#var should_freeze = false
		#if current_scene.has_method("is_chat_visible") and current_scene.is_chat_visible():
		#	should_freeze = true
		#elif current_scene.has_method("is_inventory_visible") and current_scene.is_inventory_visible():
		#	should_freeze = true

		#if should_freeze:
		#	freeze()
		#	return

	## Jump Reset
	if is_on_floor():
		if Jumps != MaxJumps:
			Jumps = MaxJumps
			IsJumping = false
			CurrentNoise = 1
			var Stream = preload("res://Stuff/Sounds/universfield-game-character-fall-131797.mp3")
			if not MovementAudioPlayer.playing and not IsQuickFalling:
				MovementAudioPlayer.Play(Stream)
				FPCamera.rotation_degrees.z = 0
		if WallJumps != MaxWallJumps:
			WallJumps = MaxWallJumps
		if IsWallRunning:
			IsWallRunning = false

	if not is_on_floor():
		velocity.y -= DesiredGravity.y * delta
	
	#if not is_on_floor() and not is_on_wall():
		#if CurrentSpeed < DiveEndSpeed and CurrentSpeed >= BaseSpeed:
			#Speed = lerp(Speed, Speed * 1.15, 0.5)



## Input / Movement stuff :]
	if InputBlocked == false:
	## If Statement Movement
		if not IsSliding and not IsDiving and not IsDead:
			IsWalking = true
	
		if IsWalking:
			MovementBasic()
			#DesiredGravity = Gravity
			if CurrentSpeed <= BaseSpeed + 0.1:
				Fov = SetFov # Change dis later...
	
	## Input Press
		if Input.is_action_just_pressed("Jump") and not IsQuickFalling: #and not is_on_wall():
			Jump()
		if Input.is_action_pressed("Crouch") and not IsSliding and not IsDiving and CurrentSpeed < RunSpeed and not IsQuickFalling:# and not IsCrouching:
			Crouch()
		if Input.is_action_pressed("Run") and not IsSliding and not IsDiving and not IsCrouching and is_on_floor():
			Run()
		if Input.is_action_just_pressed("Crouch") and Input.is_action_pressed("Run") and is_on_floor():
			Slide()
		if Input.is_action_pressed("Crouch") and CurrentSpeed > BaseSpeed + 0.1 and UnderRay.Under == null and not is_on_wall():
			Dive()
		if Input.is_action_pressed("RMB") and HoldingNode.HandsFull == false:
			LedgeHold()
		if Input.is_action_pressed("RMB") and not IsClinging and CurrentSpeed > CrouchSpeed:
			WallRun()
		if Input.is_action_just_pressed("Parry") and CanParry:
			Parry(ParryBody)
		if Input.is_action_pressed("Crouch") and velocity.y < 0 and not is_on_wall() and not IsSliding and not IsDiving and CurrentSpeed < RunSpeed:
			QuickFall()
			#print(velocity.y)
	
	## Input Release
		if Input.is_action_just_released("Crouch") and AboveRay.Above == null:
			UnCrouch()
		if Input.is_action_just_released("Run") and not IsSliding and not IsDiving:
			Speed = BaseSpeed

	## Other Movement ifs



	move_and_slide()

## Movement and Player Actions ##






func MovementBasic() -> void:
	if CanMove == true:
		var _input_direction: Vector2 = Vector2.ZERO
		if is_multiplayer_authority():
			_input_direction = Input.get_vector("Left","Right","Up","Down")
		var _direction: Vector3 = transform.basis * Vector3(_input_direction.x, 0, _input_direction.y).normalized()
		Direction = _direction
		#if _body:
			#_direction = _direction.rotated(Vector3.UP, _spring_arm_offset.rotation.y)

		if _direction:
			if CurrentSpeed > BaseSpeed + 0.1 and not is_on_floor_only() and not IsSliding and not IsDiving and not IsWallRunning:
				velocity.x = lerp(velocity.x, ((_direction.x * 1.5) * CurrentSpeed), 0.35 / CurrentSpeed)
				velocity.z = lerp(velocity.z, ((_direction.z * 1.5) * CurrentSpeed), 0.35 / CurrentSpeed)
			else:
				velocity.x = _direction.x * CurrentSpeed
				velocity.z = _direction.z * CurrentSpeed
			
			
			#if _body:
				#_body.apply_rotation(velocity)
			if CurrentSpeed > Speed:
				CurrentSpeed -= 0.1
				if CurrentSpeed > Speed and CurrentSpeed <= Speed + 0.11:
					CurrentSpeed = Speed
			
			if CurrentSpeed + 0.1 < Speed:
				CurrentSpeed += 0.1
			elif not is_on_floor():
				if CurrentSpeed < Speed * 1.5:
					CurrentSpeed += 0.1
			
			
			
			## HeadBob
			if is_on_floor() and not IsSliding and not IsDiving and not IsClinging:
				BobIndex += 0.035 * CurrentSpeed
				
				
				var XBob = sin(BobIndex / 2)
				var YBob = sin(BobIndex)
				CamOffset.position.x = (XBob / 25)
				CamOffset.position.y = 1.25 + (YBob / 25)
				if CamOffset.position.y <= 1.245 and not FootstepPlayer.playing:
				#if YBob < 0.0 and YBob > -0.1:
					Footstep()
				#print(YBob)
				
				var ZBob = sin(BobIndex / 2)
				HoldingNode.position.z = ZBob / 35
				
				## Noticability stuff
				if not IsCrouching and CurrentNoise < RunNoise:
					CurrentNoise = WalkNoise
				
			else:
				CamOffset.position.x = 0.0
				CamOffset.position.y = 1.25
			
		else:
			if IsSliding:
				velocity.x = move_toward(velocity.x, 0, CurrentSpeed * 0.25)
				velocity.z = move_toward(velocity.z, 0, CurrentSpeed * 0.25)
			else:
				velocity.x = move_toward(velocity.x, 0, CurrentSpeed * 0.85)
				velocity.z = move_toward(velocity.z, 0, CurrentSpeed * 0.85)
			
			if not IsCrouching:
				Speed = BaseSpeed
				CurrentNoise = 1
			#CurrentSpeed = 0
			if CurrentSpeed > 0.0:
				CurrentSpeed -= 0.5
			else:
				CurrentSpeed = 0.0
			
			## HeadBob
			BobIndex = lerp(BobIndex,0.0,1)
			CamOffset.position.x = 0.0
			CamOffset.position.y = 1.25
			HoldingNode.position.z = 0
			
			## Noticability
			if not IsCrouching and CurrentNoise < RunNoise:
				CurrentNoise = 0



func Jump():
	if CanMove == true:
		if Jumps > 0:
			IsJumping = true
			velocity.y = JumpVelocity + JumpCharge
			Jumps -= 1
			$UI/HUD/SpeedPanel/CurrentAction.text = str("Action:","\n","Jumping")
			CurrentNoise = JumpNoise
			JumpCharge = 0
			var Stream = preload("res://Stuff/Sounds/ClothesSwoosh.mp3")
			if not MovementAudioPlayer.playing:
				MovementAudioPlayer.Play(Stream)



func Crouch():
	IsCrouching = true
	Speed = CrouchSpeed
	BaseCollisionShape.disabled = true
	CrouchCollisionShape.disabled = false
	$UI/HUD/SpeedPanel/CurrentAction.text = str("Action:","\n","Crouching")
	FPCamera.position.y = lerp(FPCamera.position.y, -0.75, 0.25)
	CurrentNoise = CrouchNoise
	Fov = SetFov - CrouchFov
	
	if IsCrouching:
		await get_tree().create_timer(0.55).timeout
	else:
		JumpCharge = 0
	if IsCrouching:
		JumpCharge = 2.5
	#sprint("JumpCharge: ", JumpCharge)
func UnCrouch():
	if AboveRay.Above == null:
		Speed = BaseSpeed
		BaseCollisionShape.set_deferred("disabled", false)
		CrouchCollisionShape.set_deferred("disabled", true)
		FPCamera.position.y = lerp(FPCamera.position.y, 0.0, 0.75)
		FPCamera.position.y = 0.0
		IsCrouching = false
		IsSliding = false
		IsDiving = false
		IsWalking = true
		IsQuickFalling = false
		DesiredGravity = Gravity
		FPCamera.rotation_degrees.y = 180.0
		floor_stop_on_slope = true
		floor_max_angle = deg_to_rad(MaxSlopeAngle)
		Fov = SetFov
		IsHiding = false
		IsSilent = false
		$UI/HUD/SpeedPanel/CurrentAction.text = str("Action:","\n","Standing")
	else:
		Crouch()
		IsHiding = true
		IsSilent = true



#func Sit():
	#IsCrouching = true
	#Speed = CrouchSpeed
	#if BaseCollisionShape.disabled == false:
		#BaseCollisionShape.disabled = true
		#CrouchCollisionShape.disabled = false
	#$UI/HUD/SpeedPanel/CurrentAction.text = str("Action:","\n","Sitting")
	#FPCamera.position.y = lerp(FPCamera.position.y, 0.65, 0.35)



func Run():
	Speed = RunSpeed
	$UI/HUD/SpeedPanel/CurrentAction.text = str("Action:","\n","Running")
	Fov = SetFov + RunFov
	CurrentNoise = RunNoise



func Slide():
	IsSliding = true
	$UI/HUD/SpeedPanel/CurrentAction.text = str("Action:","\n","Sliding")
	FPCamera.position.y = lerp(FPCamera.position.y, -0.75, 0.45)
	Fov = SetFov + SlideFov
	floor_stop_on_slope = false
	CurrentNoise = SlideNoise
	floor_max_angle = deg_to_rad(5)
	Speed = SlideStartSpeed
	CurrentSpeed = SlideStartSpeed
	var Stream = preload("res://Stuff/Sounds/freesound_community-magazine-slide-100131.mp3")
	if CurrentSpeed == SlideStartSpeed:
		MovementAudioPlayer.Play(Stream)
	await get_tree().create_timer(0.25).timeout
	if Input.is_action_pressed("Crouch"):
		Speed = SlideEndSpeed
		if is_on_slope():
			var Vel = transform.basis * velocity
			Vel.z -= 10
			CurrentSpeed += 10
			print("sloped n slanted")
	else:
		Speed = BaseSpeed
	#if CurrentSpeed <= SlideEndSpeed + 0.1: #(SlideEndSpeed * 2.5):
	#	UnCrouch()



func Dive():
	IsDiving = true
	$UI/HUD/SpeedPanel/CurrentAction.text = str("Action:","\n","Diving")
	FPCamera.position.y = lerp(FPCamera.position.y, -0.55, 0.45)
	Fov = SetFov + DiveFov
	CurrentNoise = DiveNoise
	Speed = DiveStartSpeed
	CurrentSpeed = DiveStartSpeed
	await get_tree().create_timer(0.25).timeout
	Speed = DiveEndSpeed
	if is_on_floor():
		IsDiving = false
		if CurrentSpeed > RunSpeed:
			Slide()
		else:
			UnCrouch()



func WallRun():
	if not Input.is_action_pressed("Jump"):
		if RightRay.get_collider() != null or LeftRay.get_collider() != null:
			$UI/HUD/SpeedPanel/CurrentAction.text = str("Action:","\n","WallRunning")
			DesiredGravity = Vector3(0,4.5,0)
			Speed = WallRunSpeed
			CurrentNoise = RunNoise
			IsWallRunning = true
			if RightRay.get_collider() != null:
				FPCamera.rotation_degrees.z = 10
			if LeftRay.get_collider() != null:
				FPCamera.rotation_degrees.z = -10
	elif Input.is_action_just_pressed("Jump") and WallJumps > 0 and CanWallJump and is_on_wall():
		DesiredGravity = Gravity
		CurrentSpeed = WallRunSpeed
		CanMove = true
		velocity.y = 2.25
		WallJumps -= 1
		Jumps = 1
		
		FPCamera.rotation_degrees.z = 0.0
		
		var Stream: AudioStream = preload("res://Stuff/Sounds/ClothesSwoosh.mp3")
		MovementAudioPlayer.Play(Stream)
		
		#var Force: Force3D = Force3D.new()
		#add_child(Force)
		var PlayerVelocity = transform.basis * velocity
		if RightRay.get_collider() != null:
			PlayerVelocity.x += 50.0
			print("BUMP TO THE LEFT")
		elif LeftRay.get_collider() != null:
			PlayerVelocity.x -= 50.0
			print("BUMP TO THE RIGHT")
		#Force.Velocity.x = -PlayerVelocity.x
		#print(-PlayerVelocity)
		#Force.F = 10
		#Force.SetupFinished.emit()
		#Force.Move()
		
		CanWallJump = false
		await get_tree().create_timer(0.65).timeout
		CanWallJump = true
		$UI/HUD/SpeedPanel/CurrentAction.text = str("Action:","\n","WallJumping")
	if RightRay.get_collider() == null and LeftRay.get_collider() == null:
		FPCamera.rotation_degrees.z = 0



func QuickFall():
	if UnderRay.Under == null:
		IsQuickFalling = true
		DesiredGravity += Vector3(0,25,0)
		if JumpCharge < 5:
			JumpCharge += 0.5 #0.075
		FPCamera.position.y = lerp(FPCamera.position.y, -0.5, 0.25)
		$UI/HUD/SpeedPanel/CurrentAction.text = str("Action:","\n","Falling")
	else:
		DesiredGravity = Gravity
		UnCrouch()
		await get_tree().create_timer(0.5).timeout
		if not IsCrouching and not IsQuickFalling:
			JumpCharge = 0.0
			var Stream: AudioStream = preload("res://Stuff/Sounds/freesound_community-land2-43790.mp3")
			MovementAudioPlayer.Play(Stream)



func LedgeHold():
	if InfrontRay.Infront != null and LookAtRay.LookingAt == null and FPCamera.rotation_degrees.x > 2.5 and FPCamera.rotation_degrees.x < 85 and CanCling:
		if not IsClinging:
			var Stream = preload("res://Stuff/Sounds/Wallet1.mp3")
			MovementAudioPlayer.Play(Stream)
		
		if not Input.is_action_pressed("Jump"):
			IsClinging = true
			#DesiredGravity = 0.0
			CurrentNoise = LedgeGrabNoise
			if velocity.y <= 2.5:
				velocity.y = 0.0
			Speed = CrouchSpeed
			$UI/HUD/SpeedPanel/CurrentAction.text = str("Action:","\n","Clinging")
		elif Input.is_action_just_released("RMB"):
			#DesiredGravity = Gravity
			Speed = BaseSpeed
			IsClinging = false
		elif Input.is_action_just_pressed("Jump") and IsClinging:
			CanCling = false
			velocity.y = 7.5
			IsClinging = false
			Jumps = 1
			await get_tree().create_timer(1).timeout
			CanCling = true



func Parry(_body: Node3D):
	CanParry = false
	$UI/HUD/SpeedPanel/CurrentAction.text = str("Action:","\n","Punching")
	ParryMesh.visible = true
	if Global.UseDebug:
		print("Trying to Parry: ",_body)
	if _body != self:
		if LookAtRay.LookingAt != null and LookAtRay.LookingAt != self:
			_body = LookAtRay.LookingAt
		
		if _body != null:
			if _body.has_method("TakeDamage") or _body.is_in_group("Alive") or _body.is_class("Player") or _body.is_class("BaseNPC"):
				_body.TakeDamage.rpc(ParryDamage)
				if _body.is_class("CharacterBody3D"):
					var Force: Force3D = Force3D.new()
					_body.add_child(Force,true)
					Force.Velocity = Vector3(0.0,0.0,-1.0)
					Force.F = ParryForce / 4.0
					_body.global_basis = FPCamera.global_basis
					Force.SetupFinished.emit()
					#Force.Move()
					await get_tree().create_timer(0.035).timeout
				await get_tree().create_timer(0.05).timeout
			
			if _body:
				if _body.has_method("set_freeze_enabled"):
					_body.set_freeze_enabled(false)
					var Force: Force3D = Force3D.new()
					_body.add_child(Force,true)
					Force.Velocity = Vector3(0.0,0.0,-1.0)
					Force.F = ParryForce / _body.mass
					_body.global_basis = FPCamera.global_basis
					Force.SetupFinished.emit()
					Force.Move()
					await get_tree().create_timer(0.035).timeout

	CurrentNoise = 5
	CurrentVisibility = 3
	await get_tree().create_timer(0.1).timeout
	CurrentNoise = 1
	CurrentVisibility = 1
	ParryMesh.visible = false
	CanParry = true



## Death and Other functions ##







func freeze():
	velocity.x = 0
	velocity.z = 0
	CurrentSpeed = 0
	CanMove = false
	#_body.animate(Vector3.ZERO)



#@rpc("any_peer","call_remote")
func Stop():
	CanMove = false
	CurrentSpeed = 0.0



@rpc("any_peer","call_local")
func TakeDamage(Damage: float):
	Health -= Damage
	$UI/HUD/Blood.modulate = Color(1,1,1,1)
	await get_tree().create_timer(0.5).timeout
	$UI/HUD/Blood.modulate = Color(1,1,1,0)



@rpc("any_peer","call_local")
func Death():
	IsDead = true
	freeze()
	InputBlocked = true
	RespawnAudioStream.stream = DeathSound
	RespawnAudioStream.play()
	Died.emit(self)
	#IsRagdolled = true # Ragdolling does not work yet.
	DeathScreen.visible = true
	if not Network.KeepInventory:
		#if player_inventory and HoldingNode:
		#	player_inventory.ClearAll()
		if UserInventory and HoldingNode:
			UserInventory.Clear()
			HoldingNode.ClearHands()
	if Global.UseDebug:
		print(self, " Died!!")
	await get_tree().create_timer(RespawnTime).timeout
	if IsDead:
		#ResetCharacter()
		ResetValues()



@rpc("any_peer","call_local")
func ResetCharacter():
	var PlayerScene = preload("res://Characters/Player.tscn")
	var NewPlayer = PlayerScene.instantiate() as Player
	Parent.add_child(NewPlayer)
	NewPlayer.ResetValues()
	if Global.UseDebug:
		print("Old Instance ", self)
	queue_free()
	if Global.UseDebug:
		print(self, " Reseting...")
		print("New Instance ", NewPlayer)

@rpc("any_peer","call_remote")
func ResetValues():
	Health = MaxHealth
	global_transform.origin = RespawnPos
	CurrentSpeed = 0.0
	velocity = Vector3.ZERO
	rotation = Vector3(0,0,0)
	FPCamera.rotation = Vector3(0,deg_to_rad(180),0)
	InputBlocked = false
	global_position = RespawnPos
	#await RespawnAudioStream.finished
	DesiredGravity = Gravity
	IsRagdolled = false
	IsWalking = true
	CanMove = true
	RespawnAudioStream.stream = RespawnSound
	RespawnAudioStream.play()

	$UI/HUD/Blood.modulate = Color(1,1,1,0)
	DeathScreen.visible = false
	set_process(true)
	set_physics_process(true)
	if Global.UseDebug:
		print(self, " Reset!")
		print(self, " Can Process: ", can_process())
	IsDead = false



func Footstep():
	var Stream: AudioStream
	var Floor: Node3D = UnderRay.get_collider()
	if Floor != null:
		#if  Floor.has_node("CollisionNoise"):
			#Stream = Floor.get_node("CollisionNoise").Stream
			#FootstepPlayer.Play.rpc(Stream,0.0,0.1 * CurrentSpeed)
		#else:
			Stream = FootstepSound
			if CurrentSpeed > 2.5:
				FootstepPlayer.Play.rpc(Stream,0.0,0.05 * CurrentSpeed + randf_range(0.5,1))
			else:
				FootstepPlayer.Play.rpc(Stream,0.0,0.75	)

## Commands and Miscallaneous Functions ##






func Teleport(Who: Node3D, Where: Vector3):
	if Who and Where:
		Who.global_position = Where
	else:
		print("Need Who and Where variables to not be nil")



func Fly():
	if IsFlying == false:
		IsFlying = true
		DesiredGravity = Vector3.ZERO
	else:
		IsFlying = false
		DesiredGravity = Gravity
		rotation_degrees.x = 0.0



func ParryAreaEntered(_body):
	ParryBody = _body
func ParryAreaExited(_body):
	ParryBody = null



func is_on_slope() -> bool: ## This works when the slope angle is more than floor_slope_angle.
	if is_on_wall_only() && velocity.y < 0:
		#print("On a slope.. :]")
		return true
	else:
		return false



## Multiplayer template stuff ##






@rpc("any_peer", "reliable")
func change_nick(new_nick: String):
	if nickname:
		nickname.text = new_nick

#func get_color_overlay(CurrentColorOverride: Color) -> Color:
	##CurrentColorOverride = ColorOverride
	#return CurrentColorOverride

func get_main_mesh(ChosenSpecies: SpeciesEnum) -> Mesh:
	match ChosenSpecies:
		SpeciesEnum.Felmitt: return FelmittModel as Mesh
		#SpeciesEnum.Canire: return CanireModel
		#SpeciesEnum.Aviamn: return AviamnModel
		_: return FelmittModel

@rpc("any_peer", "reliable")
func set_player_skin(SkinColor: Color, Species: SpeciesEnum) -> void:
	#var OverlayColor = get_color_overlay
	#get_color_overlay(SkinColor)
	SkinColor = ColorOverride
	if Global.UseDebug:
		print("ColorOverride: ", ColorOverride)
	#var PlayerModel = get_main_mesh(ModelName)
	
	if MainMesh.mesh:
		#MainMesh.mesh = PlayerModel
		MainMesh.material_overlay.set("albedo_color", SkinColor)

	#if SkinColor and ModelName:
		#MainMesh.mesh = get_main_mesh(ModelName)
		#var OverlayMat: StandardMaterial3D = StandardMaterial3D.new()
		#OverlayMat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		#OverlayMat.albedo_color = ColorOverride
		#var OverlayMat = MainMesh.material_overlay
		#OverlayMat.create_placeholder() #set(albedo_color,get_color_overlay(SkinColor))
		#MainMesh.mesh = PlayerModel
		#MainMesh.material_overlay.set("albedo_color", SkinColor)
		#print(str(OverlayMat))

	#set_mesh_texture(_bottom_mesh, texture)
	#set_mesh_texture(_chest_mesh, texture)
	#set_mesh_texture(_face_mesh, texture)
	#set_mesh_texture(_limbs_head_mesh, texture)

#func set_mesh_texture(mesh_instance: MeshInstance3D, texture: CompressedTexture2D) -> void:
	#if mesh_instance:
		#var material := mesh_instance.get_surface_override_material(0)
		#if material and material is StandardMaterial3D:
			#var new_material := material
			#new_material.albedo_texture = texture
			#mesh_instance.set_surface_override_material(0, new_material)



## Inventory Stuffs

func UpdateInventory():
	#Weight = player_inventory.GetWeight()
	Weight = UserInventory.GetWeight()
	print("Weight: ", Weight)



## Inventory Network Functions - Server authoritative, client-specific
#@rpc("any_peer", "call_local", "reliable")
#func request_inventory_sync():
#	if Global.UseDebug:
#		print("Debug: request_inventory_sync called on player ", name, " (authority: ", get_multiplayer_authority(), ") by client ", multiplayer.get_remote_sender_id())
#
#	if not multiplayer.is_server():
#		return
#
#	var requesting_client = multiplayer.get_remote_sender_id()
#	if requesting_client != get_multiplayer_authority():
#		push_warning("Client " + str(requesting_client) + " tried to request inventory for player " + str(get_multiplayer_authority()))
#		return
#
#	if player_inventory:
#		sync_inventory_to_owner.rpc_id(requesting_client, player_inventory.to_dict())
#
#@rpc("any_peer", "call_local", "reliable")
#func sync_inventory_to_owner(inventory_data: Dictionary):
#	if Global.UseDebug:
#		print("Debug: sync_inventory_to_owner called on player ", name, " (authority: ", get_multiplayer_authority(), ") - local unique id: ", multiplayer.get_unique_id(), " from: ", multiplayer.get_remote_sender_id())
#
#	if multiplayer.get_remote_sender_id() != 1:
#		return
#
#	if not is_multiplayer_authority():
#		return
#
#	if not player_inventory:
#		player_inventory = PlayerInventory.new()
#	player_inventory.from_dict(inventory_data)
#
#	var level_scene = get_tree().get_current_scene()
#	if level_scene:
#		if is_multiplayer_authority() or get_multiplayer_authority() == multiplayer.get_unique_id():
#			if Global.UseDebug:
#				print("Debug: This is the local player, updating UI")
#			if level_scene.has_method("update_local_inventory_display"):
#				level_scene.update_local_inventory_display()
#			if level_scene.has_node("InventoryUI"):
#				var inventory_ui = level_scene.get_node("InventoryUI")
#				if inventory_ui.visible and inventory_ui.has_method("refresh_display"):
#					if Global.UseDebug:
#						print("Debug: Calling refresh_display directly on InventoryUI")
#					inventory_ui.refresh_display()
#		else:
#			if Global.UseDebug:
#				print("Debug: Not the local player, skipping UI update")
#
#@rpc("any_peer", "call_local", "reliable")
#func request_move_item(from_slot: int, to_slot: int, quantity: int = -1):
#	if Global.UseDebug:
#		print("Debug: request_move_item called - from:", from_slot, " to:", to_slot, " on player ", name, " (authority: ", get_multiplayer_authority(), ") by client ", multiplayer.get_remote_sender_id())
#
#	if not multiplayer.is_server():
#		return
#
#	var requesting_client = multiplayer.get_remote_sender_id()
#	if requesting_client != get_multiplayer_authority():
#		push_warning("Client " + str(requesting_client) + " tried to modify inventory for player " + str(get_multiplayer_authority()))
#		return
#
#	if not player_inventory:
#		return
#
#	if from_slot < 0 or from_slot >= PlayerInventory.INVENTORY_SIZE or to_slot < 0 or to_slot >= PlayerInventory.INVENTORY_SIZE:
#		push_warning("Invalid slot indices: from=" + str(from_slot) + " to=" + str(to_slot))
#		return
#
#	var success = false
#	if quantity == -1:
#		success = player_inventory.move_item(from_slot, to_slot)
#		if not success:
#			success = player_inventory.swap_items(from_slot, to_slot)
#			if Global.UseDebug:
#				print("Debug: Swapped items between slots ", from_slot, " and ", to_slot)
#		else:
#			if Global.UseDebug:
#				print("Debug: Moved item from slot ", from_slot, " to ", to_slot)
#	else:
#		success = player_inventory.move_item(from_slot, to_slot, quantity)
#		if Global.UseDebug:
#			print("Debug: Moved ", quantity, " items from slot ", from_slot, " to ", to_slot)
#
#	if success:
#		if Global.UseDebug:
#			print("Debug: Move successful, syncing inventory to owner ", get_multiplayer_authority())
#		var owner_id = get_multiplayer_authority()
#		if owner_id != 1:
#			sync_inventory_to_owner.rpc_id(owner_id, player_inventory.to_dict())
#		else:
#			var level_scene = get_tree().get_current_scene()
#			if level_scene and level_scene.has_method("update_local_inventory_display"):
#				level_scene.update_local_inventory_display()
#	else:
#		if Global.UseDebug:
#			print("Debug: Move/swap failed")
#
#@rpc("any_peer", "call_local", "reliable")
#func request_add_item(item_id: String, quantity: int = 1):
#	if Global.UseDebug:
#		print("Debug: request_add_item called on player ", name, " (authority: ", get_multiplayer_authority(), ") by client ", multiplayer.get_remote_sender_id())
#
#	if not multiplayer.is_server():
#		return
#
#	var requesting_client = multiplayer.get_remote_sender_id()
#	if requesting_client != get_multiplayer_authority() and requesting_client != 1:
#		push_warning("Client " + str(requesting_client) + " tried to add items to player " + str(get_multiplayer_authority()))
#		return
#
#	if not player_inventory:
#		return
#
#	if quantity <= 0:
#		push_warning("Invalid quantity: " + str(quantity))
#		return
#
#	var item = ItemDatabase.get_item(item_id)
#	if not item:
#		push_warning("Item not found: " + item_id)
#		return
#
#	var remaining = player_inventory.add_item(item, quantity)
#	var added = quantity - remaining
#	if Global.UseDebug:
#		print("Debug: Added ", added, " ", item_id, " to inventory (", remaining, " remaining)")
#
#	if added > 0:
#		var owner_id = get_multiplayer_authority()
#		if Global.UseDebug:
#			print("Debug: Syncing inventory to owner ", owner_id)
#		if owner_id != 1:
#			sync_inventory_to_owner.rpc_id(owner_id, player_inventory.to_dict())
#		else:
#			var level_scene = get_tree().get_current_scene()
#			if level_scene and level_scene.has_method("update_local_inventory_display"):
#				level_scene.update_local_inventory_display()
#
#@rpc("any_peer", "call_local", "reliable")
#func request_remove_item(item_id: String, quantity: int = 1):
#	if Global.UseDebug:
#		print("Debug: request_remove_item called on player ", name, " (authority: ", get_multiplayer_authority(), ") by client ", multiplayer.get_remote_sender_id())
#
#	if not multiplayer.is_server():
#		return
#
#	var requesting_client = multiplayer.get_remote_sender_id()
#	if requesting_client != get_multiplayer_authority():
#		push_warning("Client " + str(requesting_client) + " tried to remove items from player " + str(get_multiplayer_authority()))
#		return
#
#	if not player_inventory:
#		return
#
#	if quantity <= 0:
#		push_warning("Invalid quantity: " + str(quantity))
#		return
#
#	var removed = player_inventory.remove_item(item_id, quantity)
#
#	if removed > 0:
#		var owner_id = get_multiplayer_authority()
#		if owner_id != 1:
#			sync_inventory_to_owner.rpc_id(owner_id, player_inventory.to_dict())

func get_inventory() -> Inventory: #PlayerInventory:
	#return player_inventory
	return UserInventory

#func _add_starting_items():
	#if not player_inventory:
		#return
#
	#var uspmatch = ItemDatabase.get_item("USPM")
	#var remington = ItemDatabase.get_item("M870")
	#var spear = ItemDatabase.get_item("SPEAR")
	#var flashlight = ItemDatabase.get_item("FLASHLIGHT")
#
	#if uspmatch:
		#player_inventory.add_item(uspmatch, 1)
	#if remington:
		#player_inventory.add_item(remington, 1)
	#if spear:
		#player_inventory.add_item(spear, 1)
	#if flashlight:
		#player_inventory.add_item(flashlight, 1)
