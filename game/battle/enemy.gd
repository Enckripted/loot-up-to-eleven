class_name Enemy
extends BattleEntity

var _attacks: AttackProbTable
var _item_drops: ItemProbTable

func add_attack(attack: Attack, weight: float) -> Enemy:
	_attacks.add_attack(attack, weight)
	return self

func add_item_drop(item: Item, weight: float) -> Enemy:
	_item_drops.add_item(item, weight)
	return self

func fuck() -> Enemy:
	return self

func choose_target(opponents: Array[BattleEntity]) -> BattleEntity:
	assert(len(opponents) > 0)
	return opponents[0]

func choose_attack() -> Attack:
	return _attacks.roll()

func take_turn(delta: float, heroes: Array[Hero]):
	var ents: Array[BattleEntity] = []
	ents.assign(heroes) #work around to godot not accepting arrays with children of the type desired
	super._take_turn(delta, ents)

# IMPORTANT: this assumes that the child wont try to do anything
# stupid like add attacks while coming from a definition
static func init_from_def(def: Enemy):
	var enemy = Enemy.new(def.name, def.max_health)
	enemy._attacks = def._attacks
	enemy._item_drops = def._item_drops
	return enemy

func _init(_name: String, _max_health: int) -> void:
	super(_name, _max_health)
	_attacks = AttackProbTable.new()
	_item_drops = ItemProbTable.new()
