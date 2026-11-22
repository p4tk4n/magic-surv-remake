class_name Upgrade
extends Button

@onready var spell_icon: TextureRect = $MarginContainer/BoxContainer3/SpellIcon
@onready var spell_name: Label = $MarginContainer/BoxContainer3/BoxContainer2/SpellName
@onready var spell_desc: Label = $MarginContainer/BoxContainer3/BoxContainer2/SpellDesc

@export var upgrade_window: Control

var is_max_level: bool = false
var is_active: bool

func set_params(new_icon: Texture2D, new_name: String, new_desc: String) -> void:
	spell_icon.texture = new_icon
	spell_name.text = new_name
	spell_desc.text = new_desc
	
	if is_active:
		spell_name.add_theme_color_override("font_outline_color", Color(0.0,0.0,0.0,1.0))
		spell_desc.add_theme_color_override("font_outline_color", Color(0.0,0.0,0.0,1.0))
	elif not is_active:
		spell_name.add_theme_color_override("font_outline_color", Color(0.1,0.5,0.1,1.0))
		spell_desc.add_theme_color_override("font_outline_color", Color(0.1,0.5,0.1,1.0))
		
	if is_max_level:
		spell_name.add_theme_color_override("font_color", Color.LIGHT_SEA_GREEN)
		spell_desc.add_theme_color_override("font_color", Color.CYAN)
		spell_desc.text = "Mutation(s) available!"
		
	queue_redraw()

func _on_pressed() -> void:
	upgrade_window.spell_picked.emit(spell_name.text)
	print("Picked spell: ", spell_name.text)
	
