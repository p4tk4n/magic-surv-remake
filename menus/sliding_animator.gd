class_name SlidingAnimator
extends Node

@export var nodes_to_slide: Array[Control] = []
@export var stagger: float = 0.08 #delay between elements
@export var offset: Vector2 = Vector2(800.0,.0)
@export var duration: float = 0.7

func animate_all():
	var tween = create_tween().set_parallel(true)
	var i = 0
	for node in nodes_to_slide:
		var target_pos: Vector2 = node.position
		node.position = target_pos + offset
		#node.modulate.a = 0.0
		var delay = i * stagger
		tween.tween_property(node, "position", target_pos, duration).set_delay(delay).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		i += 1
