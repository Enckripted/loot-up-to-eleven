class_name MelterMachine
extends Machine

const MELT_TIME := 10

func get_ingot_from_material(mat: Item.ItemMaterial):
	if mat == Item.ItemMaterial.Bronze:
		return ItemTable.get_item_with_id("ingot_bronze")
	assert(false, "Found gear material that wasn't caught")
	return ItemTable.get_item_with_id("ingot_bronze")

func input_has_same_mat() -> Array[Item]:
	assert(input_inventory.size > 0)

	var compare = input_inventory.slots[0].item
	if compare == null:
		return []

	var inputs: Array[Item] = []
	for slot in input_inventory.slots:
		if slot.empty() or slot.item.type != Item.Type.Gear or slot.item.item_material != compare.item_material:
			return []
		inputs.append(slot.item)
	return inputs

func scan_recipe_and_start() -> Recipe:
	var inputs := input_has_same_mat()
	if len(inputs) > 0:
		return Recipe.new(inputs, [get_ingot_from_material(inputs[0].item_material)], MELT_TIME)
	return null

func on_tick():
	pass

func _init():
	super(3, 1)
