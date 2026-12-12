class_name InventorySlot
extends RefCounted

#for ui
signal item_changed

var item: Item
var rejections: Array[Callable] = []

func _verify(_item: Item):
	var ok := true
	for f in rejections:
		ok = ok && _item != null && f.call(_item)
	return ok

func empty():
	return item == null

func add(_item: Item) -> bool:
	if not empty() or not _verify(_item):
		return false
	item = _item
	item_changed.emit()
	return true

func pop() -> Item:
	var ret = item
	item = null
	item_changed.emit()
	return ret

func swap(slot: InventorySlot) -> bool:
	if not slot._verify(item) or (slot.item != null and not _verify(slot.item)):
		return false
	var it := pop()
	add(slot.pop())
	slot.add(it)
	return true

func set_rejection_criteria(f: Callable):
	rejections.append(f)
