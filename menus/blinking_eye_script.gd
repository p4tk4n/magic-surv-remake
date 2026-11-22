extends AnimatedSprite2D

@export var chance_per_sec: float = 0.1

func _ready() -> void:
	randomize()
	
func _process(delta: float) -> void:
	if not is_playing() and randf() < chance_per_sec * delta:
		play("default")
		print("bingo")
	
