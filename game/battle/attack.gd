class_name Attack

#idea is to use a builder pattern so these are easy to make
var name: String

var cast_time := 0.0
var min_damage := 0
var max_damage := 0	

var audio_stream: AudioStream

func set_damage_range(min_dam: int, max_dam: int) -> Attack:
	min_damage = min_dam
	max_damage = max_dam
	return self

# we might need to change this outside of constructor (like in hero)
func set_cast_time(time: float) -> Attack:
	cast_time = time
	return self

func set_sfx(_audio_stream: AudioStream) -> Attack:
	audio_stream = _audio_stream
	return self

func cast_on_entity(ent: BattleEntity):
	var damage = randi_range(min_damage, max_damage)
	ent.deal_damage(damage)

func copy() -> Attack:
	var n = Attack.new(name, cast_time)
	n.min_damage = min_damage
	n.max_damage = max_damage
	n.audio_stream = audio_stream
	return n

func _init(_name: String, _cast_time: float) -> void:
	name = _name
	cast_time = _cast_time