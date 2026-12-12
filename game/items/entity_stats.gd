class_name EntityStats
extends Resource

@export var strength := 0
@export var dexterity := 0
@export var constitution := 0

func add(other: EntityStats) -> EntityStats:
	return EntityStats.new([strength+other.strength, dexterity+other.dexterity, constitution+other.constitution])

func copy() -> EntityStats:
	return EntityStats.new([strength, dexterity, constitution])

func _init(stats: Array[int]=[0,0,0]):
	strength = stats[0]
	dexterity = stats[1]
	constitution = stats[2]
