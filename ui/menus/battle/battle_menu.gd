extends Control

@onready var battle_label := $CenterContainer/BattleLabel as Label
@onready var battle_entites_ui := $BattleEntities as BattleEntities

var battle: Battle

var nextHeroes: Array[Hero] = []
var nextEnemies: Array[Enemy] = []

func _on_heroes_won():
	nextHeroes = battle.heroes
	nextEnemies = [
		Enemy.new("TestEnemy1", 20),
		Enemy.new("TestEnemy1", 20),
	]

func _on_enemies_won():
	nextHeroes = [Hero.new("TestHero", 50, [1,1,1])]
	nextEnemies = [
		Enemy.new("TestEnemy1", 20),
		Enemy.new("TestEnemy1", 20),
	]

func _on_finished_battle_anim():
	battle.start_new_battle(nextHeroes, nextEnemies)

func _ready() -> void:
	battle = Battle.new()
	battle_entites_ui.setup(battle)

	battle.start_new_battle([Hero.new("TestHero", 50, [1,1,1])], [
		Enemy.new("TestEnemy1", 20),
		Enemy.new("TestEnemy1", 20),
	])

	battle.heroes_won_battle.connect(_on_heroes_won)
	battle.enemies_won_battle.connect(_on_enemies_won)
	battle_entites_ui.finished_battle_anim.connect(_on_finished_battle_anim)


func _process(delta: float) -> void:
	battle.tick(delta)
	if not battle.battle_ongoing:
		battle_label.text = "nothing"
		return

	var text = ""
	for hero in battle.heroes:
		text += "%s - (%d/%d)\n" % [hero.name, hero.health, hero.max_health]
		if hero.selected_attack:
			text += "%s (%f/%f)\n" % [hero.selected_attack.name, hero.time_casting, hero.selected_attack.cast_time]
		else:
			text += "Not casting\n"
	for enemy in battle.enemies:
		text += "%s - (%d/%d)\n" % [enemy.name, enemy.health, enemy.max_health]
		if enemy.selected_attack:
			text += "%s (%f/%f)\n" % [enemy.selected_attack.name, enemy.time_casting, enemy.selected_attack.cast_time]
		else:
			text += "Not casting\n"

	battle_label.text = text
