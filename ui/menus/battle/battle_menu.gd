extends Control

@export var gear_selector_scene: PackedScene

@onready var battle_label := $CenterContainer/BattleLabel as Label
@onready var battle_entites_ui := $BattleEntities as BattleEntities
@onready var selector_container := $SelectorContainer as VBoxContainer

var battle: Battle

var nextHeroes: Array[Hero] = []
var nextEnemies: Array[Enemy] = []

func add_gear_selector(hero: Hero):
	var nscene = gear_selector_scene.instantiate() as HeroGearSelector
	nscene.setup(hero)
	selector_container.add_child(nscene)

func gen_enemies() -> Array[Enemy]:
	var test_enemy = EnemyTable.get_enemy_with_id("test_enemy")
	return [
		Enemy.init_from_def(test_enemy),
		Enemy.init_from_def(test_enemy),
	]

func start_battle():
	for hero in nextHeroes:
		var taken := false
		for selector in selector_container.get_children():
			selector = selector as HeroGearSelector
			if selector.hero == hero:
				taken = true
				break
		if not taken:
			add_gear_selector(hero)

	battle.start_new_battle(nextHeroes, nextEnemies)

func _on_heroes_won():
	nextHeroes = battle.heroes
	nextEnemies = gen_enemies()

func _on_enemies_won():
	nextHeroes = [Hero.new("TestHero", 50, 5, EntityStats.new([1,1,1]))]
	nextEnemies = gen_enemies()

func _on_finished_battle_anim():
	start_battle()

func _ready() -> void:
	battle = Battle.new()
	battle_entites_ui.setup(battle)

	nextHeroes = [Hero.new("TestHero", 50, 5, EntityStats.new([1,1,1]))]
	nextEnemies = gen_enemies()
	start_battle()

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
