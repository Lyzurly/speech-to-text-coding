extends CanvasLayer

@onready var device_input: OptionButton = %Device_Input

var input_devices: Array = AudioServer.get_input_device_list()
var devices_input: Array = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	device_input.item_selected.connect(_on_input_selected)
	device_input.get_popup().always_on_top = get_window().always_on_top
	
	devices_input = input_devices.duplicate(true)
	
	for input_device in devices_input:
		device_input.add_item(input_device)
		print("added ",input_device)
	
	#_on_input_selected(6)
	
func _on_input_selected(device):
	var devices_to_set: Array = input_devices.duplicate(true)
	#print(devices_to_set)
	var set_device: String = devices_to_set.pop_at(device)
	AudioServer.input_device = set_device
	var current_input_device: String = AudioServer.get_input_device()
	print("input option ",current_input_device, " selected")
