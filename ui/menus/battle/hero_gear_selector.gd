class_name HeroGearSelector
extends PanelContainer

@export var inventory_slot_scene: PackedScene

@onready var name_label = $MarginContainer/VBoxContainer/Label
@onready var slot_container = $MarginContainer/VBoxContainer/HBoxContainer

var hero: Hero

func _on_hero_killed():
	queue_free()

func setup(_hero: Hero):
	hero = _hero

func _ready() -> void:
	assert(hero != null)

	hero.killed.connect(_on_hero_killed)

	name_label.text = hero.name
	for slot in hero.gear_slots:
		var nslot = inventory_slot_scene.instantiate() as InventorySlotUi
		nslot.inventory_slot = slot
		slot_container.add_child(nslot)
