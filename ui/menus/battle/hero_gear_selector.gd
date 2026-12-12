class_name HeroGearSelector
extends PanelContainer

@export var inventory_slot_scene: PackedScene

@onready var name_label = $MarginContainer/VBoxContainer/HeroInfo/HeroName as Label
@onready var stats_label = $MarginContainer/VBoxContainer/HeroInfo/HeroStats as Label
@onready var slot_container = $MarginContainer/VBoxContainer/HBoxContainer

var hero: Hero
var dumb: Array[String] = ["He", "Ch", "Bo", "Ma"]

func _on_hero_killed():
	queue_free()

func _on_stats_changed():
	stats_label.text = build_stats_text()

func build_stats_text():
	var stats = hero.stats
	return "STR: %d - DEX: %d - CON: %d" % [stats.strength, stats.dexterity, stats.constitution]

func setup(_hero: Hero):
	hero = _hero

func _ready() -> void:
	assert(hero != null)

	hero.killed.connect(_on_hero_killed)
	hero.stats_updated.connect(_on_stats_changed)

	name_label.text = hero.name
	stats_label.text = build_stats_text()

	var i = 0
	for slot in hero.gear_slots:
		var nslot = inventory_slot_scene.instantiate() as InventorySlotUi
		nslot.setup(slot, dumb[i])
		slot_container.add_child(nslot)
		i += 1
	for slot in hero.consumable_slots:
		var nslot = inventory_slot_scene.instantiate() as InventorySlotUi
		nslot.setup(slot, "C")
		slot_container.add_child(nslot)
