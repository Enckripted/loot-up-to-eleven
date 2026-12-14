class_name InventorySlotUi
extends PanelContainer

signal drop_finished

@export var item_spritesheet: Texture2D
@export var tooltip_label_scene: PackedScene

@onready var drag_container := $DragContainer as Control
@onready var texture_rect := $DragContainer/TextureRect as TextureRect
@onready var durability_bar := $DragContainer/ProgressBar as ProgressBar
@onready var slot_icon_tex := $TextureRect as TextureRect

var inventory_slot: InventorySlot
var slot_tex: Texture2D

var atlas_tex := AtlasTexture.new()

var rich_text: RichTextLabel

func _on_item_changed():
	if inventory_slot.empty():
		set_empty_texture()
		tooltip_text = ""
		durability_bar.visible = false
		return
	
	var item = inventory_slot.item
	var sheet_pos = item.sheet_pos
	set_tex_region(Rect2(16 * sheet_pos.x, 16 * sheet_pos.y, 16, 16))
	
	tooltip_text = item.get_tooltip()
	if rich_text != null:
		rich_text.text = tooltip_text

	var is_gear = not inventory_slot.empty() and item.type == Item.Type.Gear
	durability_bar.visible = is_gear
	if is_gear:
		durability_bar.value = (item.gear_durability as float) / item.max_gear_durability * 100

func _on_drop_finished():
	drag_container.visible = true

func _make_custom_tooltip(for_text: String) -> RichTextLabel:
	if for_text == "":
		return null
	rich_text = tooltip_label_scene.instantiate() as RichTextLabel
	rich_text.text = for_text
	return rich_text

func _get_drag_data(_at_position: Vector2) -> Variant:
	var drag_preview := drag_container.duplicate()
	var drag_tex := drag_preview.get_node("TextureRect") as TextureRect
	var drag_bar := drag_preview.get_node("ProgressBar") as ProgressBar
	var offset = Vector2(-drag_tex.size.x / 2, -drag_tex.size.y / 2)
	drag_tex.position = offset
	drag_bar.offset_top -= offset.y
	drag_bar.offset_bottom -= offset.y
	#drag_bar.position.y -= offset.y
	
	set_drag_preview(drag_preview)
	drag_container.visible = false

	return self

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	return data is InventorySlotUi

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	if not (data is InventorySlotUi):
		return

	var other_slot = data as InventorySlotUi
	other_slot.inventory_slot.swap(inventory_slot)
	other_slot.drop_finished.emit() # let that slot handle any behavior it needs to

func set_empty_texture():
	texture_rect.texture = null

func set_tex_region(r: Rect2):
	texture_rect.texture = atlas_tex
	atlas_tex.region = r

func setup(_inventory_slot: InventorySlot, _slot_tex: Texture2D=null):
	inventory_slot = _inventory_slot
	slot_tex = _slot_tex

func _ready() -> void:
	assert(inventory_slot != null)

	if slot_tex != null:
		slot_icon_tex.texture = slot_tex
	atlas_tex.atlas = item_spritesheet
	set_empty_texture()

	inventory_slot.item_changed.connect(_on_item_changed)
	drop_finished.connect(_on_drop_finished)
	_on_item_changed()
