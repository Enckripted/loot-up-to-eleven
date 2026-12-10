class_name EntityStats
extends Resource

@export var strength: int
@export var dexterity: int
@export var constitution: int

static func create(stats: Array[int]):
	var es = EntityStats.new()
	es.strength = stats[0]
	es.dexterity = stats[1]
	es.constitution = stats[2]