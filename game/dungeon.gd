class_name Dungeon
extends RefCounted

signal completed

var name: String
var flavor: String
var levels: int
var gold_reward: int
var color: Color

var enemy_table: EnemyProbTable
var enemy_count := 1
var enemy_extra_roll := 0
var current_level := 0

var enemy_tables: Array[EnemyProbTable] = []
var enemy_counts: Array[int] = []
var enemy_extra_rolls: Array[int] = []
var enemy_table_levels: Array[int] = []
var index := 0

func add_table_at_floor(table: EnemyProbTable, _enemy_count: int, _enemy_extra_roll: int, _level: int) -> Dungeon:
	assert(_level <= levels, "Can't go over max level")
	enemy_tables.append(table)
	enemy_counts.append(_enemy_count)
	enemy_extra_rolls.append(_enemy_extra_roll)
	enemy_table_levels.append(_level)
	return self

func generate_encounter() -> Array[Enemy]:
	if current_level == 0:
		advance_level()
	
	var enemies: Array[Enemy] = []
	for i in range(enemy_count):
		enemies.append(enemy_table.roll_nonnull())
	for i in range(enemy_extra_roll):
		enemies.append(enemy_table.roll_nonnull())
	return enemies

func advance_level():
	current_level += 1
	while index < len(enemy_tables) and current_level >= enemy_table_levels[index]:
		enemy_table = enemy_tables[index]
		enemy_count = enemy_counts[index]
		enemy_extra_roll = enemy_extra_rolls[index]
		index += 1

	if current_level > levels:
		Globals.gold += gold_reward
		completed.emit()

func reset():
	current_level = 0
	index = 0
	advance_level()

func _init(_name: String, _flavor: String, _levels: int, _gold_reward: int, _color: Color, _start_enemy_table, _start_enemy_count, _start_enemy_rolls) -> void:
	self.name = _name
	self.flavor = _flavor
	self.levels = _levels
	self.gold_reward = _gold_reward
	self.color = _color
	self.current_level = 0

	add_table_at_floor(_start_enemy_table, _start_enemy_count, _start_enemy_rolls, 1)
