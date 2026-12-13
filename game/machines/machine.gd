@abstract class_name Machine

var input_inventory: Inventory
var output_inventory: Inventory

var current_recipe: Recipe
var running_time: float

var running := false

## works off of current_inputs
func consume_inputs():
	for input in current_recipe.input_slots:
		for slot in input_inventory.slots:
			if slot.item == input:
				slot.pop()
				break

func space_to_cancel_recipe():
	return input_inventory.empty_slots() >= len(current_recipe.input_slots)

## cancels regardless of space, use the space_to_cancel check beforehand
func cancel_recipe():
	for input in current_recipe.input_slots:
		input_inventory.add_item(input)

	current_recipe = null
	running_time = 0
	running = false

func finish_recipe():
	for output in current_recipe.output_slots:
		output_inventory.add_item(output.copy())
	
	current_recipe = null
	running_time = 0
	running = false

func try_start_recipe():
	var found_recipe = scan_recipe_and_start()
	if found_recipe == null:
		return
	
	current_recipe = found_recipe
	running_time = 0
	running = true
	consume_inputs()

## this function expects to have side effects modifying current_inputs
## and current_outputs. should also check for output space if reasonable
## this is bad design but its quicker than any sane alternative
@abstract func scan_recipe_and_start() -> Recipe

@abstract func on_tick()

func tick(delta: float):
	running_time += delta
	on_tick()

	if current_recipe == null:
		return
	if running_time >= current_recipe.time:
		finish_recipe()

func _init(_num_input_slots: int, _num_output_slots: int) -> void:
	input_inventory = Inventory.new(_num_input_slots)
	output_inventory = Inventory.new(_num_output_slots)
	
	input_inventory.changed.connect(try_start_recipe)
