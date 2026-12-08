class_name InventorySlot
extends RefCounted

#for ui
signal item_changed

var item: Item

func _init() -> void:
	pass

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

func swap(slot: InventorySlot):
	var it := pop()
	add(slot.pop())
	slot.add(it)