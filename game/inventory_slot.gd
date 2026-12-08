class_name InventorySlot
extends RefCounted

#for ui
signal item_changed

var item: Item

func _init() -> void:
	item_changed.connect(func(): print("emit item_changed"))

func empty():
	return item == null

func add(_item: Item) -> bool:
	if not empty():
		return false
	item = _item
	item_changed.emit()
	return true

func pop() -> Item:
	var ret = item
	item = null
	item_changed.emit()
	return ret