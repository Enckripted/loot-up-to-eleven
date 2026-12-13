class_name Inventory
extends RefCounted

signal changed

var slots: Array[InventorySlot]
var size := 0

func _init(_size: int) -> void:
	size = _size
	for i in range(size):
		var slot = InventorySlot.new()
		slot.item_changed.connect(changed.emit)
		slots.push_back(slot)

func empty_slots() -> int:
	var cnt := 0
	for i in range(size):
		if slots[i].empty():
			cnt += 1
	return cnt

func add_item(item: Item) -> bool:
	#maybe make more efficient later
	for i in range(size):
		if slots[i].empty():
			slots[i].add(item)
			return true
	return false

func swap_slots(slot1: InventorySlot, slot2: InventorySlot):
	var item1 := slot1.pop()
	var item2 := slot2.pop()
	slot1.add(item2)
	slot2.add(item1)