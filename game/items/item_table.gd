extends Node

var _items_to_add: Array[Item] = [
	Item.new(0, "Test Item", Vector2(5.0, 5.0))
]

var items: Dictionary[int, Item] = {}

func get_item_with_id(id: int) -> Item:
	return items[id]

func copy_item_with_id(id: int) -> Item:
	#FIXME: actually copy item lol
	return items[id].copy

func _ready() -> void:
	for item in _items_to_add:
		items[item.id] = item

