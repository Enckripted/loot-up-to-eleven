extends Control

@onready var battle_label := $CenterContainer/BattleLabel as Label

var battle: Battle
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	battle = Battle.new()
	battle.start_new_battle([Hero.new("TestHero", 50, [1,1,1])], [
		Enemy.new("TestEnemy1", 20),
		Enemy.new("TestEnemy1", 20),
	])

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
