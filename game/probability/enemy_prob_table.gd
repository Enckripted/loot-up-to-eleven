class_name EnemyProbTable
extends WeightedProbTable

func add_enemy(enemy: Enemy, weight: float) -> EnemyProbTable:
	_add_prob(enemy, weight)
	return self

func roll() -> Enemy:
	var i = _roll_ind()
	return Enemy.init_from_def(_items[i] as Enemy)

func roll_nonnull() -> Enemy:
	#FIXME: turn me into a for loop iterating through interal table if this causes problems
	var i = _roll_ind()
	while _items[i] == null:
		i = _roll_ind()
	return Enemy.init_from_def(_items[i] as Enemy)
