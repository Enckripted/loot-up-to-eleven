class_name Inventory

var slots: Array[InventorySlot]
var size := 0

func _init(_size: int) -> void:
	size = _size
	for i in range(size):
		slots.push_back(InventorySlot.new())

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