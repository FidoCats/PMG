extends Control



@export var PlayerNode: Player
@export var FPCamera: Camera3D



func _process(_delta: float) -> void:
	if not PlayerNode.is_multiplayer_authority():
		visible = false
		return
	
	if PlayerNode.InputBlocked == false:
		if Input.is_action_just_pressed("Spawnmenu") and visible == false:
			visible = true
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		elif Input.is_action_just_pressed("Spawnmenu") and visible == true:
			visible = false
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED



func _on_categories_tab_clicked(_tab: int) -> void:
	if _tab == 0:
		$Props.visible = true
	else:
		$Props.visible = false
	if _tab == 1:
		$Melee.visible = true
	else:
		$Melee.visible = false
	if _tab == 2:
		$Guns.visible = true
	else:
		$Guns.visible = false
	if _tab == 3:
		$Items.visible = true
	else:
		$Items.visible = false
	if _tab == 4:
		$Entities.visible = true
	else:
		$Entities.visible = false
	if _tab == 5:
		$NPCs.visible = true
	else:
		$NPCs.visible = false
	if _tab == 6:
		$Others.visible = true
	else:
		$Others.visible = false




@onready var BoxPreload = preload("res://Scenes/Spawnables/box.tscn") 
@onready var BigBoxPreload = preload("res://Scenes/Spawnables/LargeBox.tscn")
@onready var SkyBallPreload = preload("res://Scenes/Spawnables/SkyBall.tscn")
@onready var BlueBallPreload = preload("res://Scenes/Spawnables/small_blue_ball.tscn")
@onready var RedBallPreload = preload("res://Scenes/Spawnables/small_red_ball.tscn")
@onready var GreenBallPreload = preload("res://Scenes/Spawnables/small_green_ball.tscn")
@onready var YellowBallPreload = preload("res://Scenes/Spawnables/small_yellow_ball.tscn")
@onready var SkyCubePreload = preload("res://Scenes/Spawnables/sky_cube.tscn")
func _on_props_item_clicked(_index: int, _at_position: Vector2, _mouse_button_index: int) -> void:
	match _index:
		0:
			SpawnObject(BoxPreload)
			#var Box: Node3D = BoxPreload.instantiate()
			##Box.global_position = PlayerNode.global_position
			##Box.global_basis = FPCamera.global_basis
			#Box.global_transform = PlayerNode.global_transform
			##Box.global_position.z = PlayerNode.global_position.z - 2.5
			#Global.ObjectSpawner.add_child(Box, true)
			###Global.ObjectSpawner.spawn(Box)
			#Box.global_position.z -= 2.5
			
			
		1:
			SpawnObject.rpc_id(1,BigBoxPreload)
			#var BigBox: Node3D = BigBoxPreload.instantiate()
			#Global.ObjectSpawner.add_child(BigBox, true)
			#BigBox.global_position = FPCamera.global_position
			#BigBox.global_basis = FPCamera.global_basis
			#BigBox.global_position.z -= 2.5
		2:
			SpawnObject.rpc_id(1,SkyBallPreload)
			#var SkyBall: Node3D = SkyBallPreload.instantiate()
			#Global.ObjectSpawner.add_child(SkyBall, true)
			#SkyBall.global_position = FPCamera.global_position
			#SkyBall.global_basis = FPCamera.global_basis
			#SkyBall.global_position.z -= 2.5
		3:
			SpawnObject.rpc_id(1,BlueBallPreload)
			#var BlueBall: Node3D = BlueBallPreload.instantiate()
			#Global.ObjectSpawner.add_child(BlueBall, true)
			#BlueBall.global_position = FPCamera.global_position
			#BlueBall.global_basis = FPCamera.global_basis
			#BlueBall.global_position.z += 2.5
		4:
			SpawnObject.rpc_id(1,RedBallPreload)
			#var RedBall: Node3D = RedBallPreload.instantiate()
			#Global.ObjectSpawner.add_child(RedBall, true)
			#RedBall.global_position = FPCamera.global_position
			#RedBall.global_basis = FPCamera.global_basis
			#RedBall.global_position.z += 2.5
		5:
			SpawnObject.rpc_id(1,GreenBallPreload)
			#var GreenBall: Node3D = GreenBallPreload.instantiate()
			#Global.ObjectSpawner.add_child(GreenBall, true)
			#GreenBall.global_position = FPCamera.global_position
			#GreenBall.global_basis = FPCamera.global_basis
			#GreenBall.global_position.z += 2.5
		6:
			SpawnObject.rpc_id(1,YellowBallPreload)
			#var YellowBall: Node3D = YellowBallPreload.instantiate()
			#Global.ObjectSpawner.add_child(YellowBall, true)
			#YellowBall.global_position = FPCamera.global_position
			#YellowBall.global_basis = FPCamera.global_basis
			#YellowBall.global_position.z += 2.5
		7:
			SpawnObject.rpc_id(1,SkyCubePreload)
			#var SkyCube: Node3D = SkyCubePreload.instantiate()
			#Global.ObjectSpawner.add_child(SkyCube, true)
			#SkyCube.global_basis = FPCamera.global_basis
			#SkyCube.global_position = FPCamera.global_position + Vector3(0,0,2.5)

func _on_melee_item_clicked(_index: int, _at_position: Vector2, _mouse_button_index: int) -> void:
	var CurrentPlayerInventory: PlayerInventory = PlayerNode.player_inventory
	match _index:
		0:
			var spear = ItemDatabase.get_item("SPEAR")
			CurrentPlayerInventory.add_item(spear)

func _on_guns_item_clicked(_index: int, _at_position: Vector2, _mouse_button_index: int) -> void:
	var CurrentPlayerInventory: Inventory = PlayerNode.UserInventory #PlayerInventory = PlayerNode.player_inventory
	match _index:
		0:
			var uspm = ItemDatabase.get_item("USPM")
			CurrentPlayerInventory.AddItem(uspm)
		1:
			var m870 = ItemDatabase.get_item("M870")
			CurrentPlayerInventory.AddItem(m870)
		2:
			var opsmrp = ItemDatabase.get_item("OPSMRP")
			CurrentPlayerInventory.AddItem(opsmrp)
		3:
			var m4a1 = ItemDatabase.get_item("M4A1")
			CurrentPlayerInventory.AddItem(m4a1)

@onready var WeedFishPreload = preload("res://Scenes/Spawnables/Seaweed.tscn")
@onready var BaseCarPreload = preload("res://Scenes/Templates/base_vehicle.tscn")
@onready var PickupPreload = preload("res://Scenes/Spawnables/PickupTruck.tscn")
@onready var RallyCarPreload = preload("res://Scenes/Spawnables/ReallyBadRallyCar.tscn")
func _on_entities_item_clicked(_index: int, _at_position: Vector2, _mouse_button_index: int) -> void:
	match _index:
		0:
			SpawnObject.rpc_id(1,WeedFishPreload)
			#var WeedFish: Node3D = WeedFishPreload.instantiate()
			#Global.ObjectSpawner.add_child(WeedFish, true)
			#WeedFish.global_position = FPCamera.global_position
			#WeedFish.global_basis = FPCamera.global_basis
			#WeedFish.global_position.z -= 2.5
		1:
			SpawnObject.rpc_id(1,BaseCarPreload)
			#var BaseCar = BaseCarPreload.instantiate()
			#Global.ObjectSpawner.add_child(BaseCar, true)
			#BaseCar.global_position = FPCamera.global_position
			#BaseCar.global_position += Vector3(0,1,2.5)
		2:
			SpawnObject.rpc_id(1,PickupPreload)
			#var Pickup = PickupPreload.instantiate()
			#Global.ObjectSpawner.add_child(Pickup, true)
			#Pickup.global_position = FPCamera.global_position
			#Pickup.global_position += Vector3(0,1,2.5)
		3:
			SpawnObject.rpc_id(1,RallyCarPreload)
			#var RallyCar: Node3D = RallyCarPreload.instantiate()
			#Global.ObjectSpawner.add_child(RallyCar)
			#RallyCar.global_position = FPCamera.global_position
			#RallyCar.global_position += Vector3(0,1,2.5)

@onready var NPCPreload: PackedScene = preload("res://Scenes/Templates/base_npc.tscn")
@onready var WatcherPreload: PackedScene = preload("res://Scenes/Spawnables/Watcher.tscn")
@onready var RWWatcherPreorder: PackedScene = preload("res://Scenes/Spawnables/RWWatcher.tscn")
@onready var pigonPreload: PackedScene = preload("res://Scenes/Spawnables/pigon.tscn")
@onready var RangedNPCPreload: PackedScene = preload("res://Scenes/Templates/BaseNPCRanged.tscn")
func _on_npcs_item_clicked(_index: int, _at_position: Vector2, _mouse_button_index: int) -> void:
	match _index:
		0:
			SpawnObject.rpc_id(1,NPCPreload)
			#var NPC = NPCPreload.instantiate()
			#Global.ObjectSpawner.add_child(NPC, true)
			#NPC.global_position = FPCamera.global_position
			#NPC.global_basis = FPCamera.global_basis
			#NPC.global_position.z += 2.5
		1:
			SpawnObject.rpc_id(1,WatcherPreload)
			#var Watcher = WatcherPreload.instantiate()
			#Global.ObjectSpawner.add_child(Watcher, true)
			#Watcher.global_position = FPCamera.global_position
			#Watcher.global_basis = FPCamera.global_basis
			#Watcher.global_position.z += 2.5
		2:
			SpawnObject.rpc_id(1,RWWatcherPreorder)
			#var RWWatcher = RWWatcherPreorder.instantiate()
			#Global.ObjectSpawner.add_child(RWWatcher, true)
			#RWWatcher.global_position = FPCamera.global_position
			#RWWatcher.global_basis = FPCamera.global_basis
			#RWWatcher.global_position.z += 2.5
		3:
			SpawnObject.rpc_id(1,pigonPreload)
			#var pigon: Node3D = pigonPreload.instantiate()
			#Global.ObjectSpawner.add_child(pigon, true)
			#pigon.global_position = FPCamera.global_position
			#pigon.global_basis = FPCamera.global_basis
			#pigon.global_position.z += 2.5
		4:
			SpawnObject.rpc_id(1,RangedNPCPreload)

func _on_items_item_clicked(_index: int, _at_position: Vector2, _mouse_button_index: int) -> void:
	var CurrentPlayerInventory: PlayerInventory = PlayerNode.player_inventory
	match _index:
		0:
			var flashlight = ItemDatabase.get_item("FLASHLIGHT")
			CurrentPlayerInventory.add_item(flashlight)
		1:
			var deletinator = ItemDatabase.get_item("DELETINATOR")
			CurrentPlayerInventory.add_item(deletinator)
		2:
			var bullshisher = ItemDatabase.get_item("BULLSHISHER")
			CurrentPlayerInventory.add_item(bullshisher)
		3:
			var blockplacer = ItemDatabase.get_item("BLOCKPLACER")
			CurrentPlayerInventory.add_item(blockplacer)
		4:
			var BlackLight = ItemDatabase.get_item("BLACKLIGHT")
			CurrentPlayerInventory.add_item(BlackLight)
		5:
			var Frag = ItemDatabase.get_item("FRAG")
			CurrentPlayerInventory.add_item(Frag)

#@onready var DeletinatorPreload = preload("res://Scenes/Items/Weapons/Firearms/Deletinator9000.tscn")
#@onready var BulshisherPreload = preload("res://Scenes/Items/Weapons/Firearms/RandomBullshishGo.tscn")
func _on_others_item_clicked(_index: int, _at_position: Vector2, _mouse_button_index: int) -> void:
	pass

@onready var BallpitMapPreload = preload("res://Scenes/Maps/ball_pit.tscn")
@onready var KingdomsMapPreload = preload("res://Scenes/Maps/kingdoms.tscn")
@onready var IslandTownPreload = preload("res://Scenes/Maps/m2_island_town.tscn")
func _on_maps_item_clicked(_index: int, _at_position: Vector2, _mouse_button_index: int) -> void:
	#if PlayerNode.IsAdmin == true:
		match _index:
			0:
				#if Global.MapNode.get_child_count() > 0:
					#Global.MapNode.remove_child(get_child(0))
				#var MapNode: Node3D = Global.MapNode.spawn_path
				PlayerNode.Teleport(PlayerNode, Vector3(0,25,0))
			1:
				#if Global.MapNode.get_child_count() > 0:
					#Global.MapNode.remove_child(get_child(0))
				#var BallpitMap: Node3D = BallpitMapPreload.instantiate()
				#Global.MapNode.add_child(BallpitMap)
				PlayerNode.Teleport(PlayerNode, Vector3(500,5,0))
			2:
				#if Global.MapNode.get_child_count() > 0:
					#Global.MapNode.remove_child(get_child(0))
				#var KingdomsMap: Node3D = KingdomsMapPreload.instantiate()
				#Global.MapNode.add_child(KingdomsMap)
				PlayerNode.Teleport(PlayerNode, Vector3(0,25,200))
			3:
				#if Global.MapNode.get_child_count() > 0:
					#Global.MapNode.remove_child(get_child(0))
				#var IslandTown: Node3D = IslandTownPreload.instantiate()
				#Global.MapNode.add_child(IslandTown)
				PlayerNode.Teleport(PlayerNode, Vector3(0,25,-2000))
			4:
				#if Global.MapNode.get_child_count() > 0:
					#Global.MapNode.remove_child(get_child(0))
				#var IslandTown: Node3D = IslandTownPreload.instantiate()
				#Global.MapNode.add_child(IslandTown)
				PlayerNode.Teleport(PlayerNode, Vector3(-200,25,0))



@rpc("any_peer","call_local")
func SpawnObject(Preload: PackedScene = BoxPreload):
	var Obj: Node3D = Preload.instantiate()
	
	Obj.global_transform = PlayerNode.global_transform
	
	Global.ObjectSpawner.add_child(Obj, true)
	
	Obj.global_position.y = PlayerNode.global_position.y + 5.0
	
	
	
	#Obj.global_position = FPCamera.global_position
	
	#Global.ObjectSpawner.add_child(Box, true)
	#Obj.global_position = FPCamera.global_position
	#Obj.global_basis = FPCamera.global_basis
	#Obj.global_position.z -= 2.5
	
	#var UsedPos = PlayerNode.global_position
	#print(UsedPos)
	#UsedPos.z += -2.5
	#Obj.global_position = FPCamera.global_position #UsedPos
	#Obj.transform.origin = PlayerNode.transform.origin
	#var Box: Node3D = Preload.instantiate()
	#Global.ObjectSpawner.add_child(Box, true)
	##Global.ObjectSpawner.spawn(Box)
	#Box.global_position = FPCamera.global_position
	#Box.global_basis = FPCamera.global_basis
	#Box.global_positi



func _on_close_pressed() -> void:
	$".".visible = false
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
