@abstract class_name BattleEntity
extends RefCounted

signal dealt_damage(damage: int)
signal healed_for(healed: int)
signal killed
signal cast_attack(attack: Attack)

const DEFAULT_SPRITE_PATH := "res://images/icon.svg"

var name: String
var health: int
var max_health: int

var selected_attack: Attack
var time_casting: float

var sprite_scale := Vector2(0.48, 0.48)

var _tex_path: String
var _tex_region: Rect2
var death_audio_stream: AudioStream

func kill():
	killed.emit()

func heal_for(heal: int):
	health = min(health+heal, max_health)
	healed_for.emit(heal)

func deal_damage(damage: int):
	damage = modify_incoming_damage(damage)
	
	health = max(0, health-damage)
	dealt_damage.emit(damage)
	if health == 0:
		kill()

func set_max_health(new: int):
	max_health = max(1, new)
	health = min(health, max_health)

## we currently assume tex_path points to a CompressedTexture2D
func set_texture(tex_path: String, region16: Vector2) -> BattleEntity:
	_tex_path = tex_path
	_tex_region = Rect2(region16.x*(16 + 2) + 1, region16.y*(16 + 2) + 1, 16, 16)
	return self

func set_sprite_scale(scale: Vector2) -> BattleEntity:
	sprite_scale = scale
	return self

func get_texture() -> CompressedTexture2D:
	if _tex_path != "":
		return load(_tex_path)
	return load(DEFAULT_SPRITE_PATH)

func get_texture_region() -> Rect2:
	if _tex_region != null:
		return _tex_region
	return Rect2(Vector2.ZERO, get_texture().get_size())

func set_death_sfx(_death_audio_stream: AudioStream) -> Enemy:
	death_audio_stream = _death_audio_stream
	return self

func start_attack_cast():
	selected_attack = choose_attack()
	time_casting = 0

func stop_attack_cast():
	selected_attack = null
	time_casting = 0

func attack_cast(opponents: Array[BattleEntity]):
	var target := choose_target(opponents)
	selected_attack.cast_on_entity(target)
	cast_attack.emit(selected_attack)
	selected_attack = null

@abstract func modify_incoming_damage(damage: int) -> int

@abstract func choose_attack() -> Attack

@abstract func choose_target(opponents: Array[BattleEntity]) -> BattleEntity

func _take_turn(delta: float, opponents: Array[BattleEntity]):
	if selected_attack == null:
		start_attack_cast()
	
	time_casting = min(selected_attack.cast_time, time_casting+delta)
	if time_casting == selected_attack.cast_time:
		attack_cast(opponents)

func _init(_name: String, _max_health: int) -> void:
	name = _name
	max_health = _max_health
	health = max_health
