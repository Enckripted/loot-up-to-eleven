class_name BrewerMachineUi
extends Panel

@export var inventory_slot_ui: PackedScene

@onready var inputs_container := $HBoxContainer/Inputs as HBoxContainer
@onready var outputs_container := $HBoxContainer/Outputs as HBoxContainer
@onready var recipe_progress_bar := $HBoxContainer/MarginContainer/Control/RecipeProgressBar as ProgressBar

var machine: BrewingMachine

func setup(_machine: BrewingMachine):
	machine = _machine

func _ready() -> void:
	assert(machine != null)

	for input_slot in machine.input_inventory.slots:
		var nslot_ui = inventory_slot_ui.instantiate() as InventorySlotUi
		nslot_ui.setup(input_slot)
		inputs_container.add_child(nslot_ui)
	for output_slot in machine.output_inventory.slots:
		var nslot_ui = inventory_slot_ui.instantiate() as InventorySlotUi
		nslot_ui.setup(output_slot)
		outputs_container.add_child(nslot_ui)

func _process(delta: float) -> void:
	machine.tick(delta)

	if not machine.running:
		recipe_progress_bar.value = 0
		return
	
	recipe_progress_bar.value = machine.running_time / machine.current_recipe.time * 100

	
