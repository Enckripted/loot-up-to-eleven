class_name Enemy
extends BattleEntity

var _attacks: AttackProbTable
var _item_drops: ItemProbTable

var _item_rolls := 1

func add_attack(attack: Attack, weight: float) -> Enemy:
	_attacks.add_attack(attack, weight)
	return self

func set_no_item_weight(weight: float) -> Enemy:
	_item_drops.add_item(null, weight)
	return self

func add_item_drop(item: Item, weight: float) -> Enemy:
	_item_drops.add_item(item, weight)
	return self

func set_item_rolls(rolls: int) -> Enemy:
	_item_rolls = rolls
	return self

func choose_target(opponents: Array[BattleEntity]) -> BattleEntity:
	assert(len(opponents) > 0)
	return opponents[0]

func choose_attack() -> Attack:
	return _attacks.roll()

func modify_incoming_damage(damage: int) -> int:
	return damage

func roll_item_drops() -> Array[Item]:
	if _item_drops.size() == 0:
		return []
	
	var drops: Array[Item] = []
	for i in range(_item_rolls):
		#TODO: when we refactor items to use the same methodology as enemies change this back
		var item := _item_drops.roll()
		if item != null:
			if item.type == Item.Type.Gear:
				item.roll_gear_attributes()
			drops.push_back(item.copy())
	return drops

func take_turn(delta: float, heroes: Array[Hero]):
	var ents: Array[BattleEntity] = []
	ents.assign(heroes) #work around to godot not accepting arrays with children of the type desired
	super._take_turn(delta, ents)

## IMPORTANT: attacks and item drops are passed by reference
## so please dont modify them
static func init_from_def(def: Enemy):
	var enemy = Enemy.new(def.name, def.max_health)

	#texture stuff
	enemy._tex_path = def._tex_path
	enemy._tex_region = def._tex_region
	enemy.death_audio_stream = def.death_audio_stream
	enemy.sprite_scale = def.sprite_scale

	enemy._attacks = def._attacks
	enemy._item_drops = def._item_drops
	return enemy

func _init(_name: String, _max_health: int) -> void:
	super(_name, _max_health)
	_attacks = AttackProbTable.new()
	_item_drops = ItemProbTable.new()
