class_name BrewingMachine
extends Machine

var recipes: Array[Recipe] = [
	Recipe.new(
		[ItemTable.get_item_with_id("bat_wing"), ItemTable.get_item_with_id("rat_tail")],
		[ItemTable.get_item_with_id("small_hp_pot")],
		5
	)
]

func inputs_that_contain_materials(recipe: Recipe) -> Array[Item]:
	var used: Array[Item] = []
	for recipe_input in recipe.input_slots:
		for slot in input_inventory.slots:
			if slot.item != null and slot.item.id == recipe_input.id and slot.item not in used:
				used.append(slot.item)
	return used

func scan_recipe_and_start() -> Recipe:
	for recipe in recipes:
		var valid = inputs_that_contain_materials(recipe)
		if len(valid) == len(recipe.input_slots):
			return Recipe.new(valid, recipe.output_slots, recipe.time)
	return null
	
func on_tick():
	pass

func _init() -> void:
	super(3, 1)
