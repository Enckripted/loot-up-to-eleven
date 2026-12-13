class_name Battle
extends RefCounted

signal hero_died(hero: Hero)
signal enemy_died(enemy: Enemy)

signal starting_battle
signal heroes_won_battle
signal enemies_won_battle

var heroes: Array[Hero]
var enemies: Array[Enemy]

var battle_ongoing := false

func on_hero_killed(hero: Hero):
	var ind = heroes.find(hero)
	assert(ind != -1)
	heroes.pop_at(ind)
	hero_died.emit(hero)
	try_end_battle()

func on_enemy_killed(enemy: Enemy):
	var ind = enemies.find(enemy)
	assert(ind != -1)
	enemies.pop_at(ind)
	enemy_died.emit(enemy)
	try_end_battle()

func start_new_battle(_heroes: Array[Hero], _enemies: Array[Enemy]):
	assert(_heroes.size() > 0 and _enemies.size() > 0)
	heroes = _heroes
	enemies = _enemies

	for hero in heroes:
		if not hero.killed.is_connected(on_hero_killed):
			hero.killed.connect(on_hero_killed.bind(hero))
	for enemy in enemies:
		if not enemy.killed.is_connected(on_enemy_killed): #just in case
			enemy.killed.connect(on_enemy_killed.bind(enemy))
	battle_ongoing = true
	starting_battle.emit()

func pause_battle():
	battle_ongoing = false

func unpause_battle():
	battle_ongoing = true

func try_end_battle():
	var ended := false
	if heroes.size() == 0:
		enemies_won_battle.emit()
		ended = true
	if enemies.size() == 0:
		heroes_won_battle.emit()
		ended = true
	
	if not ended:
		return
	battle_ongoing = false


func tick(delta: float):
	if not battle_ongoing:
		return
	
	for hero in heroes:
		if not battle_ongoing:
			return
		hero.take_turn(delta, enemies)

	for enemy in enemies:
		if not battle_ongoing:
			return
		enemy.take_turn(delta, heroes)

func _init() -> void:
	pass
