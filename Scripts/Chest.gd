extends RigidBody3D
class_name Chest



var Inventory: PlayerInventory
var UI: InventoryUI



func _ready() -> void:
	Inventory = PlayerInventory.new()
	
	var DEBUG_ITEM = ItemDatabase.get_item("M870")
	Inventory.add_item(DEBUG_ITEM)
	
	UI = preload("res://Scenes/ui/inventory_ui.tscn").instantiate()
	add_child(UI, true)
	UI.visible = false



func Interact(_Body: Node3D, _User: Node3D):
	UI.visible = !UI.visible
	print("Chest Opened!")
	Inventory.add_item(ItemDatabase.get_item("M870"))
	
	#print(Inventory.get_slot())



func get_inventory() -> PlayerInventory:
	return Inventory
