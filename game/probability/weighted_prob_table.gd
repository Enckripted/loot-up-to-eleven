@abstract class_name WeightedProbTable

var _items: Array[Variant]
var _weights: Array[float]
var _sum: float

func _add_prob(item: Variant, weight: float):
	_items.push_back(item)
	_weights.push_back(weight)
	_sum += weight 

func _roll_ind() -> int:
	assert(len(_items) > 0, "Tried to roll from prob table len 0")
	var rand = randf_range(0, _sum)

	#TODO: replace w binary search
	var cur = 0
	for i in range(len(_items)):
		cur += _weights[i]
		if rand <= cur:
			return i
	return -1 #should never reach here

func size() -> int:
	return len(_items)

@abstract func roll()