extends Control


@onready var joystick_size_button: JuicyButton = $Settings/JoystickCont/JoystickSizeButton
@onready var joystick_size_label: Label = $Settings/JoystickCont/JoystickSizeLabel
@onready var size_label: Label = $Settings/JoystickCont/JoystickSizeButton/SizeLabel

enum joystick_sizes{
	SMALL, MEDIUM, LARGE
}

signal closed

func _ready() -> void:
	size_label.text = str(joystick_sizes.find_key(global.current_joystick_size))

func _on_joystick_size_button_pressed() -> void:
	if global.current_joystick_size < 2:
		global.current_joystick_size += 1
	else:
		global.current_joystick_size = 0
	size_label.text = str(joystick_sizes.find_key(global.current_joystick_size))
	print(size_label.text)
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		global.switch_scene(global.scenes["main_menu"])

func _on_texture_button_pressed() -> void:
	closed.emit()
	
