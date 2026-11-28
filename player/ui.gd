extends Control

@onready var confirm_choice_screen: Panel = $ConfirmChoiceScreen

func _ready() -> void:
	confirm_choice_screen.visible = false

func _on_texture_button_pressed() -> void:
	confirm_choice_screen.visible = false
	global.switch_scene(global.scenes["main_menu"])
	
func _on_texture_button_2_pressed() -> void:
	confirm_choice_screen.visible = false

func _on_end_run_button_pressed() -> void:
	confirm_choice_screen.visible = true

func _on_settings_button_pressed() -> void:
	#global.switch_scene(global.scenes["settings"])
	global.open_scene(global.scenes["settings"],true)
