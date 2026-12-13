class_name InventoryUi
extends Control

@export var inventory_slot_scene: PackedScene

@onready var grid_container = $MarginContainer/VBoxContainer/GridContainer

var inventory: Inventory

#not done through a ready function because order is child first
func initalize(_inventory: Inventory):
	inventory = _inventory

	for i in range(inventory.size):
		var nslot = inventory_slot_scene.instantiate() as InventorySlotUi
		nslot.setup(inventory.slots[i])
		grid_container.add_child(nslot)
