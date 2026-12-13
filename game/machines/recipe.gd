class_name Recipe

var input_slots: Array[Item]
var output_slots: Array[Item]
var time: float

func _init(_input_slots: Array[Item], _output_slots: Array[Item], _time: float) -> void:
    input_slots = _input_slots
    output_slots = _output_slots
    time = _time