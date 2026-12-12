class_name InventorySlotUi
extends PanelContainer

signal drop_finished

@export var item_spritesheet: Texture2D
@export var tooltip_label_scene: PackedScene

@onready var drag_container := $DragContainer as Control
@onready var texture_rect := $DragContainer/TextureRect as TextureRect
@onready var slot_label := $Label as Label

var inventory_slot: InventorySlot
var slot_text: String

var atlas_tex := AtlasTexture.new()

func _on_item_changed():
	if inventory_slot.empty():
		set_empty_texture()
		tooltip_text = ""
		return
	
	var item = ItemTable.get_item_with_id(inventory_slot.item.id)
	var sheet_pos = item.sheet_pos
	set_tex_region(Rect2(16*sheet_pos.x, 16*sheet_pos.y, 16, 16))
	tooltip_text = item.get_tooltip()

func _on_drop_finished():
	texture_rect.visible = true

func _make_custom_tooltip(for_text: String) -> RichTextLabel:
	if for_text == "":
		return null
	var rich_text := tooltip_label_scene.instantiate() as RichTextLabel
	rich_text.text = for_text
	return rich_text

func _get_drag_data(_at_position: Vector2) -> Variant:
	var drag_preview := drag_container.duplicate()
	var drag_tex := drag_preview.get_node("TextureRect") as TextureRect
	drag_tex.position = Vector2(-drag_tex.size.x/2, -drag_tex.size.y/2)
	set_drag_preview(drag_preview)
	texture_rect.visible = false

	return self

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	return data is InventorySlotUi

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	if not (data is InventorySlotUi):
		return

	var other_slot = data as InventorySlotUi
	other_slot.inventory_slot.swap(inventory_slot)
	other_slot.drop_finished.emit() #let that slot handle any behavior it needs to

func set_empty_texture():
	texture_rect.texture = null

func set_tex_region(r:Rect2):
	texture_rect.texture = atlas_tex
	atlas_tex.region = r

func setup(_inventory_slot: InventorySlot, _slot_text: String=""):
	inventory_slot = _inventory_slot
	slot_text = _slot_text

func _ready() -> void:
	assert(inventory_slot != null)

	slot_label.text = slot_text
	atlas_tex.atlas = item_spritesheet
	set_empty_texture()

	inventory_slot.item_changed.connect(_on_item_changed)
	drop_finished.connect(_on_drop_finished)
