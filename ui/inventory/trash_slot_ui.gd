extends PanelContainer

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	return data is InventorySlotUi

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	if not (data is InventorySlotUi):
		return

	var other_slot = data as InventorySlotUi
	other_slot.inventory_slot.pop()
	other_slot.drop_finished.emit() #let that slot handle any behavior it needs to