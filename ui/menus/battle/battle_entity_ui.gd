class_name BattleEntityUi
extends Control

@export var death_fade_anim_time: float

@onready var tex_rect := $TextureRect as TextureRect
@onready var progress_bar := $ProgressBar as ProgressBar
@onready var progress_label := $ProgressBar/ProgressLabel as Label

var ent: BattleEntity

var death_anim_finished := false

func _on_killed():
	death_anim()
	await death_anim()
	queue_free()

func death_anim():
	var t := 0.0
	while is_inside_tree() and t <= death_fade_anim_time:
		modulate.a = 1 - t/death_fade_anim_time
		await get_tree().process_frame
		var delta := get_process_delta_time()
		t += delta
	modulate.a = 1

func setup(_ent: BattleEntity):
	ent = _ent

func _ready() -> void:
	assert(ent != null)
	ent.killed.connect(_on_killed)

func _process(_delta: float) -> void:
	progress_bar.value = ent.health as float / ent.max_health * 100
	progress_label.text = "%s/%s" % [str(ent.health), str(ent.max_health)]
