class_name BattleEntityUi
extends Control

@export var death_fade_anim_time: float

@onready var tex_rect := $TextureRect as TextureRect
@onready var attack_bar := $AttackBar as ProgressBar
@onready var attack_label := $AttackLabel as Label
@onready var health_bar := $HealthBar as ProgressBar
@onready var progress_label := $HealthBar/ProgressLabel as Label
@onready var audio_stream_player := $AudioStreamPlayer as AudioStreamPlayer

var ent: BattleEntity
var flip: bool

var atlas_tex := AtlasTexture.new()
var death_anim_finished := false

func _on_killed():
	if ent.death_audio_stream != null:
		audio_stream_player.stream = ent.death_audio_stream
		audio_stream_player.play()
	death_anim()

func _on_cast_attack(attack: Attack):
	if attack.audio_stream != null:
		audio_stream_player.stream = attack.audio_stream
		audio_stream_player.play()

func death_anim():
	var t := 0.0
	while is_inside_tree() and t <= death_fade_anim_time:
		modulate.a = 1 - t/death_fade_anim_time
		await get_tree().process_frame
		var delta := get_process_delta_time()
		t += delta
	modulate.a = 0

func setup(_ent: BattleEntity, _flip: bool):
	ent = _ent
	flip = _flip

func _ready() -> void:
	assert(ent != null)
	ent.killed.connect(_on_killed)
	ent.cast_attack.connect(_on_cast_attack)

	atlas_tex.atlas = ent.get_texture()
	atlas_tex.region = ent.get_texture_region()
	tex_rect.scale = ent.sprite_scale
	tex_rect.texture = atlas_tex
	tex_rect.flip_h = flip

func _process(_delta: float) -> void:
	var has_attack = ent.selected_attack != null
	attack_label.visible = has_attack
	attack_bar.visible = has_attack
	if has_attack:
		attack_label.text = ent.selected_attack.name
		attack_bar.value = ent.time_casting / ent.selected_attack.cast_time * 100

	health_bar.value = ent.health as float / ent.max_health * 100
	progress_label.text = "%s/%s" % [str(ent.health), str(ent.max_health)]
