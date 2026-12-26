extends Panel
class_name InventorySlot



signal Clicked(slot: InventorySlot)

@export var DataSlot: Slot
@export var Index: int = -1

@export var ParentInventory: InventoryPanel
@export var BGSprite: NinePatchRect
@export var Sprite: Sprite2D
@export var AmountLabel: Label

@export var RarityColors = {
	Item.ItemRarity.COMMON : Color(1, 0.1, 0.2, 0.435),
	Item.ItemRarity.UNCOMMON : Color(0.95, 0.35, 0, 0.435),
	Item.ItemRarity.RARE : Color(0.75, 0.55, 0, 0.435),
	Item.ItemRarity.EPIC : Color(0, 0.75, 0.2, 0.435),
	Item.ItemRarity.LEGENDARY : Color(0, 0.25, 0.75, 0.435),
	Item.ItemRarity.DEBUG : Color(0.25, 0, 0.75, 0.435)
}

var MouseTouch: bool = false

var MoveSlot: InventorySlot = null



func _process(_delta: float) -> void:
	if MouseTouch:
		if Input.is_action_pressed("LMB"):
			var NewSlot = GetPosOnGrid(get_local_mouse_position())
			print(NewSlot)
		elif Input.is_action_just_pressed("RMB"):
			ParentInventory.ContextMenu.visible = true
			ParentInventory.ContextMenu.position = get_local_mouse_position()
			if DataSlot.Content:
				ParentInventory.RarityLabel.text = str("Rarity: ", DataSlot.Content.rarity)
				ParentInventory.TypeLabel.text = str("Item Type: ", DataSlot.Content.item_type)
			else:
				ParentInventory.RarityLabel.text = "Rarity: "
				ParentInventory.TypeLabel.text = "Item Type: "
	else:
		if Input.is_action_just_released("LMB"):
			ParentInventory.ContextMenu.visible = false
			if not ParentInventory.MoveButton.button_pressed:
				ParentInventory.LastClickedSlot = self
				Clicked.emit(self)
	
	if ParentInventory.MoveButton.button_pressed:
		ParentInventory.SwapSlots(self)
		print("MOVEBUTTON PRESSED YAH!!")



func _ready() -> void:
	mouse_entered.connect(MouseEnter)
	mouse_exited.connect(MouseExit)
	
	DataSlot.Filled.connect(UpdateData)
	DataSlot.Emptied.connect(UpdateData)



func UpdateData():
	if DataSlot.Content != null:
		AmountLabel.text = str(DataSlot.Quantity)
		Sprite.texture = DataSlot.Content.icon
		var BGTexture = CanvasTexture.new()
		BGTexture.specular_color = GetRarityColor(DataSlot.Content.rarity)
		BGSprite.texture = BGTexture
	else:
		AmountLabel.text = ""
		Sprite.texture = null
		BGSprite.texture = null
	
	BGSprite.size = size
	Sprite.scale = (size * 0.0025)


func IsEmpty() -> bool:
	if DataSlot.Content != null and DataSlot.Quantity > 0:
		return false
	elif DataSlot.Content == null and DataSlot.Quantity != 0:
		DataSlot.Quantity = 0
		return true
	else:
		return true



func GetRarityColor(Rarity: Item.ItemRarity) -> Color:
	return RarityColors[Rarity]



func GetPosOnGrid(Pos: Vector2, GridSize: Vector2 = size) -> Vector2:
	return Pos.snapped(GridSize)



func MouseEnter():
	MouseTouch = true
	if DataSlot.Content != null:
		ParentInventory.NameBox.visible = true
		ParentInventory.NameLabel.text = str(DataSlot.Content.name)

func MouseExit():
	MouseTouch = false
	ParentInventory.NameBox.visible = false
