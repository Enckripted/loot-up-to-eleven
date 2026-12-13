class_name GameScene
extends Node

@onready var inventory_ui = $InventoryUi as InventoryUi
@onready var battle_menu = $MenuSelector/BattleMenu

var player_inventory = Inventory.new(50)

var dungeon: Dungeon
var back_scene_path: String

func setup(_dungeon: Dungeon, _back_scene_path):
	dungeon = _dungeon
	back_scene_path = _back_scene_path
	
func _ready() -> void:
	player_inventory.add_item(ItemTable.copy_item_with_id("helmet_bronze"))
	player_inventory.add_item(ItemTable.copy_item_with_id("chestplate_bronze"))
	player_inventory.add_item(ItemTable.copy_item_with_id("boots_bronze"))
	player_inventory.add_item(ItemTable.copy_item_with_id("sword_bronze"))
	player_inventory.add_item(ItemTable.copy_item_with_id("shield_bronze"))
	player_inventory.add_item(ItemTable.copy_item_with_id("small_hp_pot"))
	player_inventory.add_item(ItemTable.copy_item_with_id("small_hp_pot"))

	inventory_ui.setup(player_inventory)
	battle_menu.initialize(dungeon, back_scene_path)
