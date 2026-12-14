class_name GameScene
extends Node

@onready var background := $Background as TileMapLayer
@onready var inventory_ui := $InventoryUi as InventoryUi
@onready var menu_selector := $MenuSelector as MenuSelector

var player_inventory = Inventory.new(50)

var dungeon: Dungeon
var back_scene_path: String

var brewers: Array[BrewingMachine] = []
var melters: Array[MelterMachine] = []
var anvils: Array[AnvilMachine] = []

func setup(_dungeon: Dungeon, _back_scene_path):
	dungeon = _dungeon
	back_scene_path = _back_scene_path
	
func _ready() -> void:
	for slot in player_inventory.slots:
		slot = slot as InventorySlot
		slot.pop()
	

	if dungeon == null: # no setup has been done we are in debug mode
		dungeon = DungeonTable.dungeons["abandoned_catacombs"]
		back_scene_path = "res://ui/main_menu.tscn"
		player_inventory.add_item(ItemTable.copy_item_with_id("helmet_bronze"))
		player_inventory.add_item(ItemTable.copy_item_with_id("chestplate_bronze"))
		player_inventory.add_item(ItemTable.copy_item_with_id("boots_bronze"))
		player_inventory.add_item(ItemTable.copy_item_with_id("sword_bronze"))
		
		player_inventory.add_item(ItemTable.copy_item_with_id("ingot_bronze"))
		player_inventory.add_item(ItemTable.copy_item_with_id("ingot_bronze"))
		
		player_inventory.add_item(ItemTable.copy_item_with_id("bat_wing"))
		player_inventory.add_item(ItemTable.copy_item_with_id("rat_tail"))

	background.modulate = dungeon.color

	player_inventory.add_item(ItemTable.copy_item_with_id("shield_bronze"))
	player_inventory.add_item(ItemTable.copy_item_with_id("small_hp_pot"))
	player_inventory.add_item(ItemTable.copy_item_with_id("small_hp_pot"))
	
	brewers.append(BrewingMachine.new())
	melters.append(MelterMachine.new())
	anvils.append(AnvilMachine.new())
	
	inventory_ui.initalize(player_inventory)
	menu_selector.intialize(self)
