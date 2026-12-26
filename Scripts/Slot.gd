extends Panel
class_name Slot



signal Emptied
signal Filled

@export var Content: Item = null
@export var Quantity: int = 0
@export var Value1: Variant
@export var Value2: Variant
@export var Value3: Variant



func GetItem() -> Item:
	if Content != null:
		return Content
	else:
		return null

func GetCount() -> int:
	return Quantity



func AddItem(NewItem: Item, Amount: int = 1):
	if Content == null:
		Content = NewItem
		Quantity = Amount
	else:
		if Content == NewItem:
			Quantity += Amount
		else:
			Content = NewItem
			Quantity = Amount
	Filled.emit()



func RemoveItem(Amount: int = -1):
	if Amount != -1:
		if Amount < Quantity:
			Quantity -= Amount
		else:
			Clear()
	else:
		Clear()
	
	if Quantity == 0 and Content != null:
		Content = null



func Clear():
	Quantity = 0
	Content = null
	Value1 = null
	Value2 = null
	Value3 = null
	Emptied.emit()



func IsEmpty() -> bool:
	if Content == null:
		return true
	else:
		return false
