
#TODO: learn how to turn this into a resource
class_name Item
extends Resource

enum Type{
	Material,
	Gear,
	Consumable,
}

enum GearType{
	Helmet = 0,
	Chestplate = 1,
	Leggings = 2,
	Boots = 3,
	Weapon = 4,
}

@export var id: int
@export var name: String
@export var sheet_pos: Vector2
@export var type: Type

## Only needed if this is of type Gear
@export_group("Gear Stats")
@export var gear_type: GearType
@export var stat_boost: EntityStats

func set_gear_type(_gear_type: GearType) -> Item:
	assert(type == Type.Gear)
	gear_type = _gear_type
	return self

func set_stat_boost(_stat_boost: EntityStats) -> Item:
	assert(type == Type.Gear)
	stat_boost = _stat_boost
	return self

func copy() -> Item:
	var item := Item.new(id, name, sheet_pos, type)
	item.gear_type = gear_type
	item.stat_boost = stat_boost
	return item

static func create(_id:int, _name:String, _sheet_pos:Vector2, _type: Type) -> Item:
	return Item.new(_id, _name, _sheet_pos, _type)

func _init(_id:=0, _name:="", _sheet_pos:=Vector2.ZERO, _type:=Type.Material) -> void:
	id = _id
	name = _name
	sheet_pos = _sheet_pos
	type = _type
