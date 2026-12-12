#TODO: learn how to turn this into a resource
class_name Item
extends Resource

signal durability_changed

enum Type {
	Material,
	Gear,
	Consumable,
}

enum GearType {
	Helmet = 0,
	Chestplate = 1,
	Leggings = 2,
	Boots = 3,
	Weapon = 4,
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
	elif t == GearType.Leggings:
		return "Leggings"
	elif t == GearType.Boots:
		return "Boots"
	elif t == GearType.Weapon:
		return "Weapon"
	else:
		return "Unknown"

@export var id: String
@export var name: String
@export var sheet_pos: Vector2
@export var type: Type

## Only needed if this is of type Gear
@export_group("Gear Stats")
@export var gear_type: GearType
@export var stat_boost: EntityStats
@export var max_gear_durability: int

var gear_durability: int

## just adds a positive sign to numbers that are >= 0
func int_to_change_str(n: int):
	return "%s%d" % ["+" if n >= 0 else "-", n]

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

func get_tooltip() -> String:
	var tooltip: Array[String] = []
	tooltip.append("[b]%s[/b] " % name + ("%d/%d" % [gear_durability, max_gear_durability] if type == Type.Gear else ""))
	tooltip.append("[color=gray][i]%s[/i][/color]" % (str_of_type(type) if type != Type.Gear else str_of_gear_type(gear_type)))
	
	if type != Type.Gear:
		return "\n".join(tooltip)

	#from here on out everything else is pretty much just for gear
	var stat_words: Array[String]
	if stat_boost.strength != 0:
		stat_words.append("STR %s" % int_to_change_str(stat_boost.strength))
	if stat_boost.dexterity != 0:
		stat_words.append("DEX %s" % int_to_change_str(stat_boost.dexterity))
	if stat_boost.constitution != 0:
		stat_words.append("CONS %s" % int_to_change_str(stat_boost.constitution))
	tooltip.append(" - ".join(stat_words))

	return "\n".join(tooltip)

func repair_durability(am: int):
	gear_durability = min(max_gear_durability, gear_durability + am)
	durability_changed.emit()

func reduce_durability(am: int):
	gear_durability = max(gear_durability - am, 0)
	durability_changed.emit()

func is_broken() -> bool:
	return gear_durability == 0

func copy() -> Item:
	var item := Item.new(id, name, sheet_pos, type)
	item.gear_type = gear_type
	item.stat_boost = stat_boost.copy()
	item.max_gear_durability = max_gear_durability
	item.gear_durability = gear_durability
	return item

static func create(_id: String, _name: String, _sheet_pos: Vector2, _type: Type) -> Item:
	return Item.new(_id, _name, _sheet_pos, _type)

func _init(_id := "", _name := "", _sheet_pos := Vector2.ZERO, _type := Type.Material) -> void:
	id = _id
	name = _name
	sheet_pos = _sheet_pos
	type = _type
	stat_boost = EntityStats.new()
