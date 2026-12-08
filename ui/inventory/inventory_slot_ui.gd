class_name InventorySlotUi
extends Control

@export var item_spritesheet: Texture2D

@onready var texture_rect = $TextureRect

var inventory_slot: InventorySlot

var atlas_tex := AtlasTexture.new()

func _on_item_changed():
	print("ok")
	if inventory_slot.empty():
		set_empty_texture()
		return
	
	var item = ItemTable.get_item_with_id(inventory_slot.item.id)
	var sheet_pos = item.sheet_pos
	set_tex_region(Rect2(16*sheet_pos.x, 16*sheet_pos.y, 16, 16))

func set_empty_texture():
	texture_rect.texture = null

func set_tex_region(r:Rect2):
	texture_rect.texture = atlas_tex
	atlas_tex.region = r

func setup(_inventory_slot: InventorySlot):
	inventory_slot = _inventory_slot

func _ready() -> void:
	assert(inventory_slot != null)

	atlas_tex.atlas = item_spritesheet
	set_empty_texture()
	
	print(inventory_slot.item_changed)
	inventory_slot.item_changed.connect(_on_item_changed)
