extends Panel
class_name InventoryPanel



@export var SlotScene: PackedScene = preload("res://Scenes/Templates/InventorySlot.tscn")
@export var InvSize: Vector2i = Vector2i(4,5)
@export var SpriteSize: Vector2 = Vector2(64,64)
@export var Padding: float = 5.0
@export var User: Node3D
@export var SlotContainer: Control
@export var NameBox: Panel
@export var NameLabel: Label
@export var ContextMenu: Panel
@export var DropButton: Button
@export var EquipButton: Button
@export var ReAddButton: Button
@export var MoveButton: Button
@export var RarityLabel: Label
@export var TypeLabel: Label

var LastClickedSlot: InventorySlot = null

var CurrentInventory: Inventory



func _ready() -> void:
	await get_tree().create_timer(0.1).timeout
	
	if User.has_method("get_inventory"):
		CurrentInventory = User.UserInventory
	else:
		push_error("User Node has no UserInventory. Creating new uncoupled UserInventory...")
		CurrentInventory = Inventory.new()
	
	CreateSlots()
	
	
	
	#MoveButton.pressed.connect(MoveContents)
	
	#await get_tree().create_timer(0.1).timeout
	#CurrentInventory.AddItem(ItemDatabase.get_item("M870"))



#func _process(_delta: float) -> void:
#	if  visible:
#		



func SwapSlots(OldSlot: InventorySlot):
	if LastClickedSlot != null:
		if LastClickedSlot != OldSlot:
			CurrentInventory.SwapSlots(LastClickedSlot, OldSlot)
		else:
			LastClickedSlot = null
	print("InventoryPanel.SwapSlots() called.")



func CreateSlots():
	CurrentInventory.Slots = []
	for i in SlotContainer.get_child_count():
		SlotContainer.remove_child(get_child(i))
	
	for i in InvSize.y:
		for j in InvSize.x:
			var Scene: InventorySlot = SlotScene.instantiate()
			Scene.size = SpriteSize
			Scene.position = Vector2((j * SpriteSize.x) + Padding, (i * SpriteSize.y) + Padding)
			if Scene.Index == -1:
				Scene.Index = j + i
			if Scene.ParentInventory == null:
				Scene.ParentInventory = self
			if Scene.DataSlot == null:
				Scene.DataSlot = Slot.new()
			
			CurrentInventory.Slots.append(Scene)
			SlotContainer.add_child(Scene, true)
