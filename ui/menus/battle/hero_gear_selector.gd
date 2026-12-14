class_name HeroGearSelector
extends PanelContainer

@export var inventory_slot_scene: PackedScene

@onready var name_label = $MarginContainer/VBoxContainer/HeroInfo/HeroName as Label
@onready var stats_label = $MarginContainer/VBoxContainer/HeroInfo/HeroStats as Label
@onready var slot_container = $MarginContainer/VBoxContainer/HBoxContainer
@onready var icon_texture = load("res://images/items_icons.png") as CompressedTexture2D

var hero: Hero
var dumb: Array[Rect2] = [Rect2(0,0,16,16),Rect2(16,0,16,16),Rect2(32,0,16,16),Rect2(48,0,16,16),Rect2(64,0,16,16)]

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

		var atlas = AtlasTexture.new()
		atlas.atlas = icon_texture
		atlas.region = dumb[i]

		nslot.setup(slot, atlas)
		slot_container.add_child(nslot)
		i += 1
	for slot in hero.consumable_slots:
		var nslot = inventory_slot_scene.instantiate() as InventorySlotUi

		var atlas = AtlasTexture.new()
		atlas.atlas = icon_texture
		atlas.region = dumb[len(dumb)-1]

		nslot.setup(slot, atlas)
		slot_container.add_child(nslot)
