extends Node
class_name Inventory



signal Changed

@export var Slots: Array[InventorySlot] = []



func AddItem(item: Item, amount: int = 1):
	print("Inventory.AddItem() called!")
	
	if HasItem(item):
		print("Inventory has ", item)
		if item.stackable:
			var ChosenSlot: InventorySlot = null
			for i in Slots:
				if ChosenSlot == null:
					if i.DataSlot.Content == item:
						ChosenSlot = i
			if amount <= item.max_stack:
				ChosenSlot.DataSlot.AddItem(item, amount)
			else:
				ChosenSlot.DataSlot.AddItem(item, item.max_stack)
				for i in Slots:
					if ChosenSlot == null:
						if i.DataSlot.Content == null:
							ChosenSlot = i
					ChosenSlot.DataSlot.AddItem(item, amount - item.max_stack) ## THIS IS A HORRID SYSTEM MY GOD!!! PLEASE FIX THIS AAAAAAAAAAAAAAAAAAAHHHHH
		else:
			var ChosenSlot: InventorySlot = null
			for k in Slots.size():
				if ChosenSlot == null:
					if Slots[k].DataSlot.Content == null:
						ChosenSlot = Slots[k]
				else:
					break
			
			if ChosenSlot != null:
				ChosenSlot.DataSlot.AddItem(item, amount)
	
	else:
		var ChosenSlot: InventorySlot = null
		for k in Slots.size():
			if ChosenSlot == null:
				if Slots[k].DataSlot.Content == null:
					ChosenSlot = Slots[k]
			else:
				break
		print(Slots)
		if ChosenSlot != null:
			ChosenSlot.DataSlot.AddItem(item, amount)
	
	for slot in Slots:
		print("Slot ", slot.Index, ": ", slot.DataSlot.Content, ", ", slot.DataSlot.Quantity)



func RemoveItem(Index: int, Amount: int = 1):
	var ChosenSlot: InventorySlot = GetSlot(Index)
	ChosenSlot.DataSlot.RemoveItem(Amount)



func HasItem(item: Item): # -> bool:
	for i in Slots:
		if i.DataSlot.Content == item:
			#return i.DataSlot.Quantity
			return true



func GetSlot(ID: int) -> InventorySlot:
	if Slots.size() > 0 and ID > -1 and ID < Slots.size():
		return Slots[ID]
	else:
		return null



func SwapSlots(NewSlot: InventorySlot, OldSlot: InventorySlot):
	print("OldValues: ", NewSlot.DataSlot.Content, ", ", OldSlot.DataSlot.Content)
	
	var SlotCache: InventorySlot = NewSlot
	print("SlotCache: ", SlotCache.DataSlot.Content)
	
	NewSlot.DataSlot.Content = OldSlot.DataSlot.Content
	NewSlot.DataSlot.Quantity = OldSlot.DataSlot.Quantity
	NewSlot.DataSlot.Value1 = OldSlot.DataSlot.Value1
	NewSlot.DataSlot.Value2 = OldSlot.DataSlot.Value2
	NewSlot.DataSlot.Value3 = OldSlot.DataSlot.Value3
	
	OldSlot.DataSlot.Content = SlotCache.DataSlot.Content
	OldSlot.DataSlot.Quantity = SlotCache.DataSlot.Quantity
	OldSlot.DataSlot.Value1 = SlotCache.DataSlot.Value1
	OldSlot.DataSlot.Value2 = SlotCache.DataSlot.Value2
	OldSlot.DataSlot.Value3 = SlotCache.DataSlot.Value3
	
	print("NewValues: ", NewSlot.DataSlot.Content, ", ", OldSlot.DataSlot.Content)



func Clear():
	Slots = []
	Changed.emit()



func GetWeight() -> float:
	var Weight: float = 0
	for i in Slots.size():
		var SLOT: InventorySlot = Slots[i]
		if not SLOT.IsEmpty():
			for j in SLOT.quantity:
				var ITEM: Item = ItemDatabase.get_item(SLOT.DataSlot.Content.id)
				Weight += ITEM.weight
	return Weight
