@abstract class_name BattleEntity
extends RefCounted

signal dealt_damage(damage: int)
signal healed_for(healed: int)
signal killed
signal cast_attack(attack: Attack)

var name: String
var health: int
var max_health: int

var selected_attack: Attack
var time_casting: float

func kill():
	print(killed.get_connections())
	killed.emit()

func heal_for(heal: int):
	health = min(health+heal, max_health)
	healed_for.emit(heal)

func deal_damage(damage: int):
	health = max(0, health-damage)
	dealt_damage.emit(damage)
	if health == 0:
		kill()

func start_attack_cast():
	selected_attack = choose_attack()
	time_casting = 0

func attack_cast(opponents: Array[BattleEntity]):
	var target := choose_target(opponents)
	selected_attack.cast_on_entity(target)
	cast_attack.emit(selected_attack)
	selected_attack = null

@abstract func choose_attack() -> Attack

@abstract func choose_target(opponents: Array[BattleEntity]) -> BattleEntity

func _take_turn(delta: float, opponents: Array[BattleEntity]):
	if selected_attack == null:
		start_attack_cast()
	
	time_casting = min(selected_attack.cast_time, time_casting+delta)
	#print(selected_attack.cast_time, " ", time_casting+delta, " ")
	if time_casting == selected_attack.cast_time:
		attack_cast(opponents)

func _init(_name: String, _max_health: int) -> void:
	name = _name
	max_health = _max_health
	health = max_health
