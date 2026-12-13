extends Menu

@export var gear_selector_scene: PackedScene

@onready var battle_label := $CenterContainer/BattleLabel as Label
@onready var battle_entites_ui := $BattleEntities as BattleEntities
@onready var selector_container := $SelectorContainer as VBoxContainer

var dungeon: Dungeon
var battle: Battle
var back_scene_path: String

var heroes: Array[Hero] = []

var finished := false

func go_back():
	get_tree().change_scene_to_file(back_scene_path)

func add_gear_selector(hero: Hero):
	var nscene = gear_selector_scene.instantiate() as HeroGearSelector
	nscene.setup(hero)
	selector_container.add_child(nscene)

func start_battle():
	var enemies := dungeon.generate_encounter()

	for hero in heroes:
		var taken := false
		for selector in selector_container.get_children():
			selector = selector as HeroGearSelector
			if selector.hero == hero:
				taken = true
				break
		if not taken:
			add_gear_selector(hero)

	battle.start_new_battle(heroes, enemies)

func _on_heroes_won():
	dungeon.advance_level()

func _on_enemies_won():
	heroes = [Hero.new("TestHero", 50, 5, EntityStats.new([0,0,0]))]
	finished = true
	dungeon.reset()
	go_back()

func _on_finished_battle_anim():
	if not finished:
		start_battle()

func _on_dungeon_completed():
	finished = true
	print("completed dungeon")
	go_back()

# this will be called last because it is in a lower node than the parent that is calling it
func initialize(_game_scene: GameScene):
	dungeon = _game_scene.dungeon
	back_scene_path = _game_scene.back_scene_path

	heroes = [Hero.new("TestHero", 99999, 5, EntityStats.new([0,0,0]))]
	dungeon.completed.connect(_on_dungeon_completed)
	

func _ready() -> void:
	battle = Battle.new()
	battle_entites_ui.setup(battle)

	battle.heroes_won_battle.connect(_on_heroes_won)
	battle.enemies_won_battle.connect(_on_enemies_won)
	battle_entites_ui.finished_battle_anim.connect(_on_finished_battle_anim)

	start_battle()

func _process(delta: float) -> void:
	battle.tick(delta)
	if not battle.battle_ongoing:
		battle_label.text = "nothing"
		return

	var text = ""

	if dungeon != null:
		text += "Level: %d/%d\n\n" % [dungeon.current_level, dungeon.levels]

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
