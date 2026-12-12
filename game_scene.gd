class_name GameScene
extends Node

@onready var inventory_ui = $InventoryUi as InventoryUi

var player_inventory = Inventory.new(50)

func _ready() -> void:
	var test = ItemTable.get_item_with_id("helmet_bronze")

	inventory_ui.setup(player_inventory)
	for i in range(3):
		player_inventory.add_item(test.copy())
