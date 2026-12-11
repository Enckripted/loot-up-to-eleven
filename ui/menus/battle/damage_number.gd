class_name DamageNumber
extends CenterContainer

@export var heal_color: Color
@export var anim_duration: float

@onready var label = $Label as Label

var amount := 0
var healing := false

func anim():
	#copied this from https://www.youtube.com/watch?v=w15rxZqfIK8
	var tween = get_tree().create_tween()
	var dx = anim_duration/10
	scale = Vector2(0.4, 0.4)
	tween.set_parallel(true)
	tween.tween_property(self, "scale", Vector2(0.7, 0.7), 0.2)
	tween.tween_property(self, "scale", Vector2.ZERO, dx*5).set_delay(dx*5)
	tween.tween_property(self, "position:y", global_position.y - 80, dx*5).set_delay(dx*5)
	tween.play()
	await tween.finished
	clear()

func clear():
	queue_free()

func setup(_amount: int, _healing: bool):
	amount = _amount
	healing = _healing

func _ready() -> void:
	label.text = str(amount)
	if healing:
		label.add_theme_color_override("font_color", heal_color)
	anim()

