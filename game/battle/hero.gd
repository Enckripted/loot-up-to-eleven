class_name Hero
extends BattleEntity

var strength: int
var dexterity: int
var constitution: int

func choose_target(opponents: Array[BattleEntity]) -> BattleEntity:
	assert(len(opponents) > 0)
	return opponents[0]

func choose_attack():
	return Attack.new("Strike").set_damage_range(5, 10).set_cast_time(1.0)

func take_turn(delta: float, opponents: Array[Enemy]):
	var ents: Array[BattleEntity] = []
	ents.assign(opponents)
	super._take_turn(delta, ents)


func _init(_name: String, _max_health: int, _stats: Array[int]) -> void:
	super(_name, _max_health)
	strength = _stats[0]
	dexterity = _stats[1]
	constitution = _stats[2]