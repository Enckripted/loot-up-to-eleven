class_name AnvilMachine
extends Machine

const WORK_TIME := 10

func find_gear_piece() -> Item:
	for slot in input_inventory.slots:
		if not slot.empty() and slot.item.type == Item.Type.Gear:
			return slot.item
	return null

func find_ingot() -> Item:
	for slot in input_inventory.slots:
		if not slot.empty() and slot.item.is_ingot:
			return slot.item
	return null

func repair_gear(item: Item) -> Item:
	assert(item.type == Item.Type.Gear)
	item = item.copy()
	item.repair_durability(999999)
	return item

func scan_recipe_and_start() -> Recipe:
	var gear := find_gear_piece()
	var ingot := find_ingot()
	if gear != null and ingot != null and gear.item_material == ingot.item_material:
		var fully_repaired = repair_gear(gear)
		return Recipe.new([gear, ingot], [fully_repaired], WORK_TIME)
	return null

func on_tick():
	pass

func _init():
	super(2, 1)