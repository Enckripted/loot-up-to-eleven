class_name AttackProbTable
extends WeightedProbTable

func add_attack(attack: Attack, weight: float):
	_add_prob(attack, weight)

func roll() -> Attack:
	var i = _roll_ind()
	return _items[i] as Attack

"""
func copy() -> AttackProbTable:
	var n = AttackProbTable.new()
	n.items.append_array(items)
	n.weights.append_array(weights)
	return n"""