extends Control

const hz_min: float = 900.
const hz_max: float = 1000.
@export var sensitivity: float = .001
# var amount: float = 0.
var is_speaking: bool = false


#@onready var jump_timer: Timer = %jump_timer
#
#const JUMP_DELAY: float = .1

func _process(delta: float) -> void:
	ani_siren(AudioServer.get_bus_effect_instance(0,0).get_magnitude_for_frequency_range(hz_min,hz_max,1).x +  AudioServer.get_bus_effect_instance(0,0).get_magnitude_for_frequency_range(hz_min,hz_max,1).y)

func ani_siren(amount):
	if amount > sensitivity:
		if not is_speaking:
			is_speaking = true
			#jump_timer.start(JUMP_DELAY)
			Globals.noise_made.emit()
	else:
		is_speaking = false
		
	#jump_timer.timeout.connect(_on_jump_timer_timeout)
	
func _on_jump_timer_timeout() -> void:
	#jump_count += 1
	pass
