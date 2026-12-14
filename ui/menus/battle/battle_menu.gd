extends Menu

@export var gear_selector_scene: PackedScene
@export var anim_distance: int
@export var anim_move_speed: int
@export var game_over_scene: PackedScene

@onready var battle_label := $CenterContainer/BattleLabel as Label
@onready var battle_entites_ui := $BattleEntities as BattleEntities
@onready var selector_container := $SelectorContainer as VBoxContainer
@onready var torches := $Torches as Control

var dungeon: Dungeon
var battle: Battle
var back_scene_path: String

var heroes: Array[Hero] = []

var finished := false

func go_back():
	get_tree().change_scene_to_file(back_scene_path)

func get_hero() -> Hero:
	var hero := Hero.new("Hero", 50, 5, EntityStats.new([0,0,0]))\
		.set_texture("res://images/humanoid2.png", Vector2(4, 0))\
		.set_sprite_scale(Vector2(1.5, 1.5))
	return hero

func add_gear_selector(hero: Hero):
	var nscene = gear_selector_scene.instantiate() as HeroGearSelector
	nscene.setup(hero)
	selector_container.add_child(nscene)

func battle_transition_animation():
	#havent a single idea why we need this but we apparently do
	await get_tree().create_timer(0.2).timeout

	var enemies := dungeon.generate_encounter()
	battle.start_new_battle(heroes, enemies)
	battle.pause_battle()

	print(battle_entites_ui.heroes_container.offset_transform_position)
	var base_position := battle_entites_ui.position
	var base_torch_position := torches.position
	
	battle_entites_ui.position = base_position + Vector2(anim_distance, 0)
	while battle_entites_ui.position.x > base_position.x:
		await get_tree().process_frame
		var delta = get_process_delta_time()
		battle_entites_ui.position += Vector2(-anim_move_speed*delta, 0)
		torches.position += Vector2(-anim_move_speed*delta, 0)
		battle_entites_ui.set_hero_offset(Vector2(-battle_entites_ui.position+base_position))

	battle_entites_ui.position = base_position
	torches.position = base_torch_position

func start_battle():
	for hero in heroes:
		var taken := false
		for selector in selector_container.get_children():
			selector = selector as HeroGearSelector
			if selector.hero == hero:
				taken = true
				break
		if not taken:
			add_gear_selector(hero)
	begin_battle_animation()

func begin_battle_animation():
	await battle_transition_animation()
	battle.unpause_battle()

func _on_heroes_won():
	dungeon.advance_level()

func _on_enemies_won():
	finished = true

	var game_over = game_over_scene.instantiate()
	game_over.get_node("VBoxContainer/Label2").text = "You made it to wave %d" % dungeon.current_level
	get_tree().current_scene.add_child(game_over)

	await get_tree().create_timer(5).timeout

	dungeon.reset()
	go_back()

func _on_finished_battle_anim():
	if not finished:
		start_battle()

func _on_dungeon_completed():
	finished = true
	print("completed dungeon")
	dungeon.reset()
	go_back()

# this will be called last because it is in a lower node than the parent that is calling it
func initialize(_game_scene: GameScene):
	dungeon = _game_scene.dungeon
	back_scene_path = _game_scene.back_scene_path

	heroes = [get_hero()]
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
