class_name BattleEntities
extends HBoxContainer

signal finished_battle_anim

@export var battle_entity_scene: PackedScene
@export var damage_num_scene: PackedScene

#TODO: this should be a random offset
@export var max_damage_num_offset := 50

@onready var game_scene = get_tree().current_scene as GameScene
@onready var heroes_container = $Heroes
@onready var enemies_container = $Enemies

var battle: Battle

func add_hero(hero: Hero) -> BattleEntityUi:
	var nscene = battle_entity_scene.instantiate() as BattleEntityUi
	nscene.setup(hero, false)
	heroes_container.add_child(nscene)
	return nscene

func add_enemy(enemy: Enemy) -> BattleEntityUi:
	var nscene = battle_entity_scene.instantiate() as BattleEntityUi
	nscene.setup(enemy, true)
	enemies_container.add_child(nscene)
	return nscene

func set_hero_offset(off: Vector2):
	heroes_container.offset_transform_position = off

func _on_starting_battle():
	#why do big code when small code do job
	for scene in heroes_container.get_children() + enemies_container.get_children():
		scene.queue_free()
	
	for hero in battle.heroes:
		var ui_obj := add_hero(hero)

		if hero.dealt_damage.is_connected(_on_entity_damage):
			hero.dealt_damage.disconnect(_on_entity_damage)
		hero.dealt_damage.connect(_on_entity_damage.bind(ui_obj))
		if hero.healed_for.is_connected(_on_entity_heal):
			hero.healed_for.disconnect(_on_entity_heal)
		hero.healed_for.connect(_on_entity_heal.bind(ui_obj))
		
	for enemy in battle.enemies:
		var ui_obj := add_enemy(enemy)
		
		if enemy.dealt_damage.is_connected(_on_entity_damage):
			enemy.dealt_damage.disconnect(_on_entity_damage)
		enemy.dealt_damage.connect(_on_entity_damage.bind(ui_obj))
		if enemy.healed_for.is_connected(_on_entity_heal):
			enemy.healed_for.disconnect(_on_entity_heal)
		enemy.healed_for.connect(_on_entity_heal.bind(ui_obj))

#so much duplicated code but wtever :(
func _on_entity_damage(amount: int, ui_obj: BattleEntityUi):
	var ndnum = damage_num_scene.instantiate() as DamageNumber
	ndnum.global_position = ui_obj.global_position + Vector2(randf()*max_damage_num_offset,randf()*max_damage_num_offset)
	ndnum.setup(amount, false)
	ndnum.visible = get_parent().visible
	get_tree().current_scene.add_child(ndnum)

func _on_entity_heal(amount: int, ui_obj: BattleEntityUi):
	var ndnum = damage_num_scene.instantiate() as DamageNumber
	ndnum.global_position = ui_obj.global_position + Vector2(randf()*max_damage_num_offset,randf()*max_damage_num_offset)
	ndnum.setup(amount, true)
	ndnum.visible = get_parent().visible
	get_tree().current_scene.add_child(ndnum)

#these are seperate because we will likely need to animate differently based on scenario
func _on_hero_died(_hero: Hero):
	pass

func _on_enemy_died(enemy: Enemy):
	var drops := enemy.roll_item_drops()
	for drop in drops:
		game_scene.player_inventory.add_item(drop)

#for both of these functions: we want to send the signal once all dead bodies have cleared
func _on_heroes_won():
	await get_tree().create_timer(1).timeout
	for enemy in enemies_container.get_children():
		enemy.queue_free()
	finished_battle_anim.emit()

func _on_enemies_won():
	await get_tree().create_timer(1).timeout
	for hero in heroes_container.get_children():
		hero.queue_free()
	for enemy in enemies_container.get_children():
		enemy.queue_free()
	finished_battle_anim.emit()

func setup(_battle: Battle):
	battle = _battle
	battle.starting_battle.connect(_on_starting_battle)
	battle.hero_died.connect(_on_hero_died)
	battle.enemy_died.connect(_on_enemy_died)
	battle.heroes_won_battle.connect(_on_heroes_won)
	battle.enemies_won_battle.connect(_on_enemies_won)
