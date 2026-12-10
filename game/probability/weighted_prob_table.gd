@abstract class_name WeightedProbTable

var items: Array[Variant]
var weights: Array[float]
var sum: float

func _add_prob(item: Variant, weight: float):
	items.push_back(item)
	weights.push_back(weight)
	sum += weight 

func _roll_ind() -> int:
	assert(len(items) > 0, "Tried to roll from prob table len 0")
	var rand = randf_range(0, sum)

	#TODO: replace w binary search
	var cur = 0
	for i in range(len(items)):
		cur += weights[i]
		if rand <= cur:
			return i
	return -1 #should never reach here

@abstract func roll()