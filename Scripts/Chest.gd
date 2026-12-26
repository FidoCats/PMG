extends RigidBody3D
class_name Chest



#var Inventory: PlayerInventory
@export var UI: InventoryPanel

var UserInventory: Inventory



func _ready() -> void:
	UserInventory = Inventory.new()
#	Inventory = PlayerInventory.new()
#	
#	var DEBUG_ITEM = ItemDatabase.get_item("M870")
#	Inventory.add_item(DEBUG_ITEM)
	
	#UI = preload("res://Scenes/ui/inventory_ui.tscn").instantiate()
	#add_child(UI, true)
	#UI.visible = false



func Interact(_Body: Node3D, _User: Node3D):
	UI.visible = !UI.visible
	print("Chest Opened!")
	
	#UI.visible = !UI.visible
	
	#Inventory.add_item(ItemDatabase.get_item("M870"))
	#
	#print(Inventory.get_slot())



func get_inventory() -> Inventory:
	return UserInventory
