extends Node

#garbage trash script that needs to be more like the other tables (string keys :P)
@export var _items_to_add: Array[Item]
var _items_to_add_code: Array[Item] = [
	Item.create("helmet_bronze", "Bronze Helmet", Vector2(6, 11), Item.Type.Gear)
	.set_max_durability(20)
	.set_gear_type(Item.GearType.Helmet)
	.set_stat_boost(EntityStats.new([1, 2, 1]))
]

var items: Dictionary[String, Item] = {}

func get_item_with_id(id: String) -> Item:
	return items[id]

func copy_item_with_id(id: String) -> Item:
	#FIXME: actually copy item lol
	return items[id].copy()

func _ready() -> void:
	for item in _items_to_add:
		assert(item.id not in items)
		items[item.id] = item
	for item in _items_to_add_code:
		assert(item.id not in items)
		items[item.id] = item
