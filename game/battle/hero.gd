class_name Hero
extends BattleEntity

signal stats_updated

const PUNCH_MIN_DMG := 3
const PUNCH_MAX_DMG := 6

var _base_max_health := 50
var _base_hp_cons := 1
var _base_dmg_str := 1
var _base_cast_reduction_dex := 0.02

var stats: EntityStats

var dmg_per_str: int
var hp_per_cons: int

var flat_dmg_reduction: int

var base_stats: EntityStats
var gear_slots: Array[InventorySlot]

var attacks: Dictionary[String, Attack] = {
	"punch": Attack.new("Punch", 1.0),
	"slash": Attack.new("Slash", 1.5),
	"bash": Attack.new("Bash", 2.0)
}
var chosen_attack: Attack

func _on_dealt_damage(_damage: int):
	_wear_down_armor()

func _on_cast_attack(_attack: Attack):
	_wear_down_weapon()

func _gear_rejection(item: Item, only_accept_type: int):
	return item.type == Item.Type.Gear and item.gear_type == only_accept_type

func _initialize_gear_slots():
	for i in range(len(Item.GearType)):
		gear_slots.push_back(InventorySlot.new())
		gear_slots[i].set_rejection_criteria(_gear_rejection.bind(i))
		gear_slots[i].item_changed.connect(_calc_stats)
	_calc_stats()

func _reset_to_base_stats():
	stats = base_stats.copy()
	dmg_per_str = _base_dmg_str
	hp_per_cons = _base_hp_cons
	flat_dmg_reduction = 0

	chosen_attack = attacks["punch"].copy()
	chosen_attack.set_damage_range(PUNCH_MIN_DMG + stats.strength * dmg_per_str, PUNCH_MAX_DMG + stats.strength * dmg_per_str)

func _calc_stats():
	_reset_to_base_stats()
	
	for gear_slot in gear_slots:
		#we assume verification of the item has already happened
		var gear := gear_slot.item
		if gear == null || gear.is_broken():
			continue
		print("calc ", gear.name, " ", len(gear.custom_behavior))
		stats = stats.add(gear.stat_boost)
		for custom_behavior in gear.custom_behavior:
			print("huh?")
			custom_behavior.call(self)

	# STR gives extra damage
	var dmg_rng = chosen_attack.max_damage - chosen_attack.min_damage
	var min_dmg = chosen_attack.min_damage + dmg_per_str * stats.strength
	chosen_attack.set_damage_range(min_dmg, min_dmg + dmg_rng)
	# DEX attacks faster
	chosen_attack.set_cast_time(chosen_attack.cast_time - _base_cast_reduction_dex * stats.dexterity)
	# CONS gives extra HP
	set_max_health(_base_max_health + hp_per_cons * stats.constitution)

	stats_updated.emit()

func _wear_down_weapon():
	var slot = gear_slots[Item.GearType.MainHand]
	if slot.item == null or slot.item.is_broken():
		return
	slot.item.reduce_durability(1)

func _wear_down_armor():
	#a shield will take all damage for a period
	var shield_slot := gear_slots[Item.GearType.MainHand]
	if shield_slot.item != null and not shield_slot.item.is_broken() and shield_slot.item.is_shield:
		shield_slot.item.reduce_durability(1)
		return
	
	var avail: Array[int] = []
	for i in range(3):
		if not gear_slots[i].empty() and gear_slots[i].item.gear_durability > 0:
			avail.append(i)
	if len(avail) == 0:
		return
	gear_slots[avail.pick_random()].item.reduce_durability(1)

func choose_target(opponents: Array[BattleEntity]) -> BattleEntity:
	assert(len(opponents) > 0)
	return opponents[0]

func choose_attack():
	return chosen_attack

func modify_incoming_damage(damage: int) -> int:
	damage -= flat_dmg_reduction
	return max(0, damage)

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
	cast_attack.connect(_on_cast_attack)
