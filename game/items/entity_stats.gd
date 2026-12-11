class_name EntityStats
extends Resource

@export var strength := 0
@export var dexterity := 0
@export var constitution := 0

func copy() -> EntityStats:
	return EntityStats.create([strength, dexterity, constitution])

static func create(stats: Array[int]) -> EntityStats:
	var es = EntityStats.new()
	es.strength = stats[0]
	es.dexterity = stats[1]
	es.constitution = stats[2]
	return es