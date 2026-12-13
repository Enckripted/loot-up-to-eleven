extends Node

func sword_behavior(hero: Hero, base_dmg: int, str_dmg: int, dmg_rng: int):
	hero.chosen_attack = hero.attacks["slash"].copy()
	hero.chosen_attack.set_damage_range(base_dmg, base_dmg+dmg_rng)
	hero.dmg_per_str = str_dmg

func shield_behavior(hero: Hero, dmg_red: int):
	hero.chosen_attack = hero.attacks["bash"].copy()
	hero.chosen_attack.set_damage_range(0, 0)
	hero.dmg_per_str = 1
	hero.flat_dmg_reduction = dmg_red

# we do want the hero to be dumb to encourage manual inv managment
# and keep player active
func hp_pot_criteria(hero: Hero):
	return hero.health != hero.max_health

func hp_pot_behavior(hero: Hero, heal: int):
	hero.heal_for(heal)

@export var _items_to_add: Array[Item]
var _items_to_add_code: Array[Item] = [
	Item.create("helmet_bronze", "Bronze Helmet", Vector2(6, 11), Item.Type.Gear)
	.set_max_durability(20)
	.set_gear_type(Item.GearType.Helmet)
	.set_material_type(Item.ItemMaterial.Bronze)
	.set_stat_boost(EntityStats.new([1, -1, 1])),

	Item.create("chestplate_bronze", "Bronze Chestplate", Vector2(0, 0), Item.Type.Gear)
	.set_max_durability(20)
	.set_gear_type(Item.GearType.Chestplate)
	.set_material_type(Item.ItemMaterial.Bronze)
	.set_stat_boost(EntityStats.new([1, -1, 1])),

	Item.create("boots_bronze", "Bronze Boots", Vector2(15, 3), Item.Type.Gear)
	.set_max_durability(20)
	.set_gear_type(Item.GearType.Boots)
	.set_material_type(Item.ItemMaterial.Bronze)
	.set_stat_boost(EntityStats.new([1, -1, 1])),

	Item.create("sword_bronze", "Bronze Longsword", Vector2(14, 20), Item.Type.Gear)
	.set_max_durability(25)
	.set_gear_type(Item.GearType.MainHand)
	.set_material_type(Item.ItemMaterial.Bronze)
	.set_stat_boost(EntityStats.new([1,0,0]))
	.set_custom_desc("Hit for 5+3STR + d6 damage every 1.5-0.05DEX seconds")
	.add_gear_behavior(sword_behavior.bind(5, 3, 6)),

	Item.create("shield_bronze", "Bronze Shield", Vector2(14, 17), Item.Type.Gear)
	.set_max_durability(20)
	.set_gear_type(Item.GearType.MainHand)
	.set_material_type(Item.ItemMaterial.Bronze)
	.set_shield_flag()
	.set_stat_boost(EntityStats.new([0,-5,0]))
	.set_custom_desc("Hit for STR damage every 2-0.05DEX seconds, reduce incoming damage by 10")
	.add_gear_behavior(shield_behavior.bind(10)),

	Item.create("small_hp_pot", "Small Health Potion", Vector2(5, 14), Item.Type.Consumable)
	.set_custom_desc("Heals 25 HP when quaffed. Heroes will use them if they would heal any health.")
	.add_consumable_beahvior(hp_pot_behavior.bind(25))
	.set_consume_criteria(hp_pot_criteria)
]

var items: Dictionary[String, Item] = {}

func get_item_with_id(id: String) -> Item:
	return items[id]

func copy_item_with_id(id: String) -> Item:
	return items[id].copy()

func _ready() -> void:
	for item in _items_to_add:
		assert(item.id not in items)
		items[item.id] = item
	for item in _items_to_add_code:
		assert(item.id not in items)
		items[item.id] = item
