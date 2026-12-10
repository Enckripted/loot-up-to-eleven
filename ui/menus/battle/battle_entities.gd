class_name BattleEntities
extends HBoxContainer

signal finished_battle_anim

@export var battle_entity_scene: PackedScene

@onready var game_scene = get_tree().current_scene as GameScene
@onready var heroes_container = $Heroes
@onready var enemies_container = $Enemies

var battle: Battle

func add_hero(hero: Hero):
	var nscene = battle_entity_scene.instantiate() as BattleEntityUi
	nscene.setup(hero)
	heroes_container.add_child(nscene)

func add_enemy(enemy: Enemy):
	var nscene = battle_entity_scene.instantiate() as BattleEntityUi
	nscene.setup(enemy)
	enemies_container.add_child(nscene)

func _on_starting_battle():
	#lazy way of keeping previous entities
	var all: Array[BattleEntityUi] = []
	#do we need to cast these?
	all.append_array(heroes_container.get_children())
	all.append_array(enemies_container.get_children())

	for ent_scene in all:
		ent_scene = ent_scene as BattleEntityUi
		var found := false
		for hero in battle.heroes:
			if hero == ent_scene.ent:
				found = true
				break
		for enemy in battle.enemies:
			if found or enemy == ent_scene.ent:
				found = true
				break
		if not found:
			ent_scene.queue_free()

	for hero in battle.heroes:
		var found := false
		for ent_scene in heroes_container.get_children():
			ent_scene = ent_scene as BattleEntityUi
			if ent_scene.ent == hero:
				found = true
		if not found:
			add_hero(hero)
	
	for enemy in battle.enemies:
		add_enemy(enemy)

#these are seperate because we will likely need to animate differently based on scenario
func _on_hero_died(_hero: Hero):
	pass

func _on_enemy_died(enemy: Enemy):
	var drops := enemy.roll_item_drops()
	for drop in drops:
		game_scene.player_inventory.add_item(drop)

#for both of these functions: we want to send the signal once all dead bodies have cleared
func _on_heroes_won():
	while enemies_container.get_child_count() > 0:
		await enemies_container.child_order_changed
	finished_battle_anim.emit()

func _on_enemies_won():
	while heroes_container.get_child_count() > 0:
		await heroes_container.child_order_changed
	finished_battle_anim.emit()

func setup(_battle: Battle):
	battle = _battle
	battle.starting_battle.connect(_on_starting_battle)
	battle.hero_died.connect(_on_hero_died)
	battle.enemy_died.connect(_on_enemy_died)
	battle.heroes_won_battle.connect(_on_heroes_won)
	battle.enemies_won_battle.connect(_on_enemies_won)
