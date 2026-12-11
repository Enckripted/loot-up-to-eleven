class_name Hero
extends BattleEntity

var stats: EntityStats
var gear_slots: Array[InventorySlot]

func _gear_rejection(item: Item, only_accept_type: int):
	return item.type == Item.Type.Gear and item.gear_type == only_accept_type

func _initialize_gear_slots():
	for i in range(len(Item.GearType)):
		gear_slots.push_back(InventorySlot.new())
		gear_slots[i].set_rejection_criteria(_gear_rejection.bind(i))

func choose_target(opponents: Array[BattleEntity]) -> BattleEntity:
	assert(len(opponents) > 0)
	return opponents[0]

func choose_attack():
	return Attack.new("Strike", 1.0).set_damage_range(5, 10)

func take_turn(delta: float, opponents: Array[Enemy]):
	var ents: Array[BattleEntity] = []
	ents.assign(opponents)
	super._take_turn(delta, ents)

func _init(_name: String, _max_health: int, _stats: Array[int]) -> void:
	super(_name, _max_health)
	stats = EntityStats.create(_stats)
	_initialize_gear_slots()
