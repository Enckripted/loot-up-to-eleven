#TODO: learn how to turn this into a resource
class_name Item
extends Resource

signal durability_changed

const MIN_DURABILITY_ROLL_DIVISOR := 4

enum Type {
	Material,
	Gear,
	Consumable,
}

enum GearType {
	Helmet = 0,
	Chestplate = 1,
	Boots = 2,
	MainHand = 3,
}

enum ItemMaterial{
	None=0,
	Bronze,
}

static func str_of_type(t: Type) -> String:
	if t == Type.Material:
		return "Material"
	elif t == Type.Gear:
		return "Gear"
	else:
		return "Consumable"

static func str_of_gear_type(t: GearType) -> String:
	if t == GearType.Helmet:
		return "Helmet"
	elif t == GearType.Chestplate:
		return "Chestplate"
	elif t == GearType.Boots:
		return "Boots"
	elif t == GearType.MainHand:
		return "Main Hand"
	else:
		return "Unknown"

@export var id: String
@export var name: String
@export var sheet_pos: Vector2
@export var type: Type
@export var is_ingot := false
@export var item_material: ItemMaterial

## Only needed if this is of type Gear
@export_group("Gear Stats")
@export var gear_type: GearType
@export var stat_boost: EntityStats
@export var max_gear_durability: int

var custom_desc: String

var gear_durability: int

var gear_behavior: Array[Callable] = []

var consumable_behavior: Array[Callable] = []
var consumable_criteria: Callable

## crimes against humanity
var is_shield := false

## just adds a positive sign to numbers that are >= 0
func int_to_change_str(n: int):
	return "%s%d" % ["+" if n >= 0 else "", n]

func set_gear_type(_gear_type: GearType) -> Item:
	assert(type == Type.Gear)
	gear_type = _gear_type
	return self

func set_stat_boost(_stat_boost: EntityStats) -> Item:
	assert(type == Type.Gear)
	stat_boost = _stat_boost
	return self

func set_max_durability(_max_durability: int) -> Item:
	assert(_max_durability != 0, "Max durability of item cant be 0")
	max_gear_durability = _max_durability
	gear_durability = _max_durability
	return self

func set_custom_desc(_custom_desc: String) -> Item:
	self.custom_desc = _custom_desc
	return self

func set_shield_flag() -> Item:
	assert(type == Type.Gear and gear_type == GearType.MainHand)
	self.is_shield = true
	return self

func set_ingot_flag() -> Item:
	assert(type == Type.Material)
	self.is_ingot = true
	return self

func set_material_type(mat: ItemMaterial) -> Item:
	assert(type == Type.Gear)
	self.item_material = mat
	return self

## All callables passed are expected to take a first parameter of Hero
## These will run before attack damage calculations, one at a time for gear
func add_gear_behavior(_behavior: Callable) -> Item:
	assert(type == Type.Gear)
	self.gear_behavior.append(_behavior)
	return self

## Callable that will be run when the item is consumed
func add_consumable_beahvior(_behavior: Callable) -> Item:
	assert(type == Type.Consumable)
	self.consumable_behavior.append(_behavior)
	return self

## this is how the hero decides whether they should use a given consumable
## should take a first parameter of Hero and return a bool
func set_consume_criteria(_criteria: Callable) -> Item:
	assert(type == Type.Consumable)
	self.consumable_criteria = _criteria
	return self

func get_tooltip() -> String:
	var tooltip: Array[String] = []
	tooltip.append("[b]%s[/b] " % name + ("%d/%d" % [gear_durability, max_gear_durability] if type == Type.Gear else ""))
	tooltip.append("[color=gray][i]%s[/i][/color]" % (str_of_type(type) if type != Type.Gear else (str_of_gear_type(gear_type) if not is_shield else "Shield")))
	
	if type == Type.Gear:
		var stat_words: Array[String]
		if stat_boost.strength != 0:
			stat_words.append("STR %s" % int_to_change_str(stat_boost.strength))
		if stat_boost.dexterity != 0:
			stat_words.append("DEX %s" % int_to_change_str(stat_boost.dexterity))
		if stat_boost.constitution != 0:
			stat_words.append("CONS %s" % int_to_change_str(stat_boost.constitution))
		tooltip.append(" - ".join(stat_words))

	if custom_desc != "":
		tooltip.append("")
		tooltip.append(custom_desc)

	return "\n".join(tooltip)

func repair_durability(am: int):
	gear_durability = min(max_gear_durability, gear_durability + am)
	durability_changed.emit()

func reduce_durability(am: int):
	gear_durability = max(gear_durability - am, 0)
	durability_changed.emit()

func is_broken() -> bool:
	return gear_durability == 0

func roll_gear_attributes() -> Item:
	gear_durability = randi_range(max(1, max_gear_durability / MIN_DURABILITY_ROLL_DIVISOR), max_gear_durability)
	return self

func meets_consume_criteria(hero: Hero):
	if consumable_criteria == null or consumable_criteria.call(hero):
		return true
	return false

func consume(hero: Hero):
	for behavior in consumable_behavior:
		behavior.call(hero)

## copies gear_behavior by reference because that shouldnt be modified on one weapon
func copy() -> Item:
	var item := Item.new(id, name, sheet_pos, type)
	item.gear_type = gear_type
	item.item_material = item_material
	item.stat_boost = stat_boost.copy()

	item.max_gear_durability = max_gear_durability
	item.gear_durability = gear_durability
	
	item.custom_desc = custom_desc
	item.gear_behavior = gear_behavior
	item.consumable_behavior = consumable_behavior
	item.consumable_criteria = consumable_criteria

	item.is_shield = is_shield
	item.is_ingot = is_ingot

	return item

static func create(_id: String, _name: String, _sheet_pos: Vector2, _type: Type) -> Item:
	return Item.new(_id, _name, _sheet_pos, _type)

func _init(_id := "", _name := "", _sheet_pos := Vector2.ZERO, _type := Type.Material) -> void:
	id = _id
	name = _name
	sheet_pos = _sheet_pos
	type = _type
	stat_boost = EntityStats.new()
