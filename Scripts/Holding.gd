extends Marker3D
class_name Holding



@export var PlayerNode: Player
@export var UsableMarker: Marker3D

var CurrentPlayerInventory: Inventory #PlayerInventory
var CurrentSlot: int = -1

var HandsFull: bool = false
var UsableSlotFull: bool = false

var Slot1: InventorySlot
var Slot2: InventorySlot
var Slot3: InventorySlot
var UsableSlot: InventorySlot
var Slot1Value: float



#func _ready() -> void:
	#CurrentPlayerInventory = PlayerNode.player_inventory
	#
	#Slot1 = CurrentPlayerInventory.get_slot(0)
	#Slot2 = CurrentPlayerInventory.get_slot(1)
	#Slot3 = CurrentPlayerInventory.get_slot(2)
	#
	#Slot1.changed.connect(UpdateSlots)
	#Slot2.changed.connect(UpdateSlots)
	#Slot3.changed.connect(UpdateSlots)



func _process(_delta: float) -> void:
	if PlayerNode.is_multiplayer_authority() and not PlayerNode.InputBlocked:
		
		CurrentPlayerInventory = PlayerNode.UserInventory #PlayerNode.player_inventory
		Slot1 = CurrentPlayerInventory.GetSlot(0)#get_slot(0)
		Slot2 = CurrentPlayerInventory.GetSlot(1)#get_slot(1)
		Slot3 = CurrentPlayerInventory.GetSlot(2)#get_slot(2)
		UsableSlot = CurrentPlayerInventory.GetSlot(3)#get_slot(3)
		
		#if not Slot1.changed.is_connected(UpdateSlots):
			#Slot1.changed.connect(UpdateSlots)
			#Slot2.changed.connect(UpdateSlots)
			#Slot3.changed.connect(UpdateSlots)
		#
		#
		#
		#if Input.is_action_just_pressed("1"):
			#HandsFull = !HandsFull
			#if get_child_count() > 0:
				#var Equipable: Node3D = get_child(0)
				#if Equipable != null:
					#Equipable.visible = HandsFull
					#if Equipable.has_method("Enable"):
						#Equipable.Enable(HandsFull)
		#
		#if Input.is_action_just_pressed("2"):
			#HandsFull = !HandsFull
			#if get_child_count() > 0:
				#var Equipable: Node3D = get_child(1)
				#if Equipable != null:
					#Equipable.visible = HandsFull
					#if Equipable.has_method("Enable"):
						#Equipable.Enable(HandsFull)
		#
		#if Input.is_action_just_pressed("3"):
			#HandsFull = !HandsFull
			#if get_child_count() > 0:
				#var Equipable: Node3D = get_child(2)
				#if Equipable != null:
					#Equipable.visible = HandsFull
					#if Equipable.has_method("Enable"):
						#Equipable.Enable(HandsFull)
		
		
		
		
		
		
		if Input.is_action_just_pressed("1"):
			#print("1 Pressed")
			Equip(1)
		
		if Input.is_action_just_pressed("2"):
			Equip(2)
			
			#if get_child_count() > 0:
				#remove_child(get_child(0))
			#
			#if HandsFull == false:
				#var SlotToId = ItemDatabase.get_item(Slot2.item_id)
				#if Slot2.item_id != "":
					#var SlotItemScene: PackedScene = SlotToId.scene
					#if Slot2 != null and SlotItemScene != null and SlotToId != null:
						#var Equipable: Node3D = SlotItemScene.instantiate()
						#add_child(Equipable, true)
						#CurrentSlot = 1
						#SlotToId.special_value_1 = Slot1Value
						#HandsFull = true
						#if Equipable.has_method("Enable"):
							#Equipable.Enable(HandsFull)
						##rpc(WeaponChanged(Equipable))
					#else:
						#HandsFull = false
						#CurrentSlot = -1
						#Slot1Value = SlotToId.special_value_1
						##rpc(HandsEmptied())
			#else:
				#CurrentSlot = -1
				#HandsFull = false
				##rpc(HandsEmptied())
		
		if Input.is_action_just_pressed("3"):
			Equip(3)   
			
			#if get_child_count() > 0:
				#remove_child(get_child(0))
			#
			#if HandsFull == false:
				#var SlotToId = ItemDatabase.get_item(Slot3.item_id)
				#if Slot3.item_id != "":
					#var SlotItemScene: PackedScene = SlotToId.scene
					#if Slot3 != null and SlotItemScene != null and SlotToId != null:
						#var Equipable: Node3D = SlotItemScene.instantiate()
						#add_child(Equipable, true)
						#CurrentSlot = 2
						#SlotToId.special_value_1 = Slot1Value
						#HandsFull = true
						#if Equipable.has_method("Enable"):
							#Equipable.Enable(HandsFull)
						##rpc(WeaponChanged(Equipable))
					#else:
						#HandsFull = false
						#CurrentSlot = -1
						#Slot1Value = SlotToId.special_value_1
						##rpc(HandsEmptied())
			#else:
				#HandsFull = false
				#CurrentSlot = -1
				##rpc(HandsEmptied())
		
		### Usable slot
		#if Input.is_action_just_pressed("Secondary Ability"):
			#if $"../Usable".get_child_count() > 0:
				#$"../Usable".remove_child($"../Usable".get_child(0))
			#
			#if UsableSlotFull == false:
				#var SlotToId = ItemDatabase.get_item(UsableSlot.item_id)
				#if UsableSlot.item_id != "":
					#var SlotItemScene: PackedScene = SlotToId.scene
					#if UsableSlot != null and SlotItemScene != null and SlotToId != null:
						#var Usable: Node3D = SlotItemScene.instantiate()
						#$"../Usable".add_child(Usable, true)
						#
						#UsableSlotFull = true
						#if Usable.has_method("Enable"):
							#UsableSlot.Enable(UsableSlotFull)
					#else:
						#UsableSlotFull = false
			#else:
				#UsableSlotFull = false
		if Input.is_action_just_pressed("Throwable"):
			UseUsable()
		
		
		
		if Input.is_action_just_pressed("Drop"):
			Drop()



func Equip(slot: int = 1):
	var UsedSlot = CurrentPlayerInventory.GetSlot(slot - 1).DataSlot#.Content  #get_slot(slot - 1)

	if get_child_count() > 0:
		remove_child(get_child(0))
	
	if HandsFull == false:
		if UsedSlot:
			#var SlotToId = ItemDatabase.get_item(UsedSlot.item_id)
			if UsedSlot.Content != null: #item_id != "":
				var UsedItem = ItemDatabase.get_item(UsedSlot.Content.id)
				var ItemScene: PackedScene = UsedItem.scene
				if UsedSlot != null and ItemScene != null and UsedItem != null:
					var Equipable: Node3D = ItemScene.instantiate()
					add_child(Equipable, true)
					CurrentSlot = slot - 1
					#SlotToId.special_value_1 = UsedSlotValue
					HandsFull = true
					if Equipable.has_method("SetUser"):
						Equipable.SetUser(PlayerNode)
					if Equipable.has_method("Enable"):
						Equipable.Enable(true)
				else:
					HandsFull = false
					#UsedSlotValue = SlotToId.special_value_1
					CurrentSlot = -1
	else:
		HandsFull = false
		CurrentSlot = -1
	
	
	
	#print("Slot ", Slot, " equipped: ", HandsFull)
	#print("MP Auth: ", get_multiplayer_authority())



func UseUsable():
	if get_child_count() > 0:
		remove_child(get_child(0))
	
	if UsableSlotFull:
		var SlotToId = ItemDatabase.get_item(UsableSlot.item_id)
		if UsableSlot.item_id != "":
			var SlotItemScene: PackedScene = SlotToId.scene
			if UsableSlot != null and SlotItemScene != null and SlotToId != null:
				var Usable: Node3D = SlotItemScene.instantiate()
				
				#var UsableItem = ItemDatabase.get_item(UsableSlot.item_id)
				UsableSlotFull = true
				
				match UsableSlot.item_id:
					"FRAG":
						Global.ObjectSpawner.add_child(Usable, true)
						Usable.global_transform = global_transform
						Usable.global_position = global_position
						var Force = Force3D.new()
						Usable.add_child(Force,true)
						Force.F = randf_range(1.5,5.0)
						#print("Usable: ", Usable, " Pos: ", Usable.global_position)
						UsableSlot.remove_item(1)
						await get_tree().create_timer(0.5).timeout
						UsableSlotFull = false
					_:
						UsableMarker.add_child(Usable, true)
		else:
			UsableSlotFull = false
	else:
		UsableSlotFull = false
	
	#print("UsablePressed")



func UpdateSlots():
	var SlotToId = ItemDatabase.get_item(Slot1.item_id)
	if Slot1.item_id != "":
		var SlotItemScene: PackedScene = SlotToId.scene
		if Slot1 != null and SlotItemScene != null and SlotToId != null:
			var Equipable: Node3D = SlotItemScene.instantiate()
			add_child(Equipable, true)
			if CurrentPlayerInventory.get_slot(CurrentSlot) != Slot1:
				Equipable.visible = false
	SlotToId = ItemDatabase.get_item(Slot2.item_id)
	if Slot2.item_id != "":
		var SlotItemScene: PackedScene = SlotToId.scene
		if Slot2 != null and SlotItemScene != null and SlotToId != null:
			var Equipable: Node3D = SlotItemScene.instantiate()
			add_child(Equipable, true)
			if CurrentPlayerInventory.get_slot(CurrentSlot) != Slot2:
				Equipable.visible = false
	SlotToId = ItemDatabase.get_item(Slot3.item_id)
	if Slot3.item_id != "":
		var SlotItemScene: PackedScene = SlotToId.scene
		if Slot3 != null and SlotItemScene != null and SlotToId != null:
			var Equipable: Node3D = SlotItemScene.instantiate()
			add_child(Equipable, true)
			if CurrentPlayerInventory.get_slot(CurrentSlot) != Slot3:
				Equipable.visible = false



func Drop():
	print("Holding.Drop() called.")
	if HandsFull and CurrentSlot != -1:
		var SelectedSlot: InventorySlot = CurrentPlayerInventory.GetSlot(CurrentSlot) #get_slot(CurrentSlot)
		if SelectedSlot.IsEmpty() == false: #DataSlot.Content != null:
			var SelectedItem = ItemDatabase.get_item(SelectedSlot.DataSlot.Content.id)
			print(SelectedItem)
			if SelectedItem.scene != null:
				print("waaaaa")
				var DroppedItem: Node3D = SelectedItem.scene.instantiate()
				Global.ObjectSpawner.add_child(DroppedItem, true)
				DroppedItem.global_position = global_position
				if DroppedItem.has_method("SetUser"):
					DroppedItem.SetUser(null)
				if DroppedItem.has_method("Enable"):
					DroppedItem.Enable(false)
			SelectedSlot.DataSlot.RemoveItem(1) #remove_item(1)
			if get_child_count() > 0:
				remove_child(get_child(0))
			PlayerNode.UpdateInventory()
			HandsFull = false
			print(SelectedSlot, " has been emptied.")



func ClearHands():
	if get_child_count() > 0:
		remove_child(get_child(0))
	CurrentSlot = -1
	HandsFull = false
