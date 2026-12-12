class_name Hero
extends BattleEntity

signal stats_updated

var _base_max_health := 50
var _base_hp_cons := 1

var _base_min_dmg := 5
var _base_dmg_range := 5
var _base_dmg_str := 1

var _base_cast_time := 1
var _base_cast_reduction_dex := 0.02

var stats: EntityStats

var _dmg_per_str: int
var _hp_per_cons: int

var base_stats: EntityStats
var gear_slots: Array[InventorySlot]

var attack = Attack.new("Strike", 1.0)

func _on_dealt_damage(_damage: int):
	_wear_down_armor()

func _gear_rejection(item: Item, only_accept_type: int):
	return item.type == Item.Type.Gear and item.gear_type == only_accept_type

func _initialize_gear_slots():
	for i in range(len(Item.GearType)):
		gear_slots.push_back(InventorySlot.new())
		gear_slots[i].set_rejection_criteria(_gear_rejection.bind(i))
		gear_slots[i].item_changed.connect(_calc_stats)
	_calc_stats()

func _calc_stats():
	stats = base_stats.copy()
	_dmg_per_str = _base_dmg_str
	_hp_per_cons = _base_hp_cons
	
	for gear_slot in gear_slots:
		#we assume verification of the item has already happened
		var gear := gear_slot.item
		if gear == null || gear.gear_durability == 0:
			continue
		stats = stats.add(gear.stat_boost)

		#and we'll put all the other effects gear can have over here

	# STR gives extra damage
	var min_dmg = _base_min_dmg + _dmg_per_str * stats.strength
	attack.set_damage_range(min_dmg, min_dmg + _base_dmg_range)
	# DEX attacks faster
	attack.set_cast_time(_base_cast_time - _base_cast_reduction_dex * stats.dexterity)
	# CONS gives extra HP
	set_max_health(_base_max_health + _hp_per_cons * stats.constitution)

	stats_updated.emit()

func _wear_down_armor():
	var avail: Array[int] = []
	for i in range(4):
		if not gear_slots[i].empty() and gear_slots[i].item.gear_durability > 0:
			avail.append(i)
	if len(avail) == 0:
		return
	gear_slots[avail.pick_random()].item.reduce_durability(1)

func choose_target(opponents: Array[BattleEntity]) -> BattleEntity:
	assert(len(opponents) > 0)
	return opponents[0]

func choose_attack():
	return attack

func take_turn(delta: float, opponents: Array[Enemy]):
	var ents: Array[BattleEntity] = []
	ents.assign(opponents)
	super._take_turn(delta, ents)

func _init(_name: String, _max_health: int, hp_per_cons: int, _base_stats: EntityStats) -> void:
	super(_name, _max_health)

	_base_max_health = _max_health
	_base_hp_cons = hp_per_cons

	base_stats = _base_stats
	_initialize_gear_slots()
	dealt_damage.connect(_on_dealt_damage)
