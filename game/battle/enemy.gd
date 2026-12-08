class_name Enemy
extends BattleEntity

func choose_target(opponents: Array[BattleEntity]) -> BattleEntity:
	assert(len(opponents) > 0)
	return opponents[0]

func choose_attack() -> Attack:
	return Attack.new("Slash").set_damage_range(1, 2).set_cast_time(1.2)

func take_turn(delta: float, heroes: Array[Hero]):
	var ents: Array[BattleEntity] = []
	ents.assign(heroes)
	super._take_turn(delta, ents)