class_name ItemProbTable
extends WeightedProbTable

func add_item(item: Item, weight: float):
	_add_prob(item, weight)

func roll() -> Item:
	var i = _roll_ind()
	return _items[i] as Item

"""
func copy() -> ItemProbTable:
	var n = ItemProbTable.new()
	for item in items:
		n.items.append((item as Item).copy())
	n.weights.append_array(weights)
	return n"""