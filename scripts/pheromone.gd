extends Node2D
class_name PheromoneNode

var strength: float = 1.0
var decay_rate: float = 0.22
var glow_color: Color = Color(0.3, 1.4, 1.8, 0.7)

func _process(delta: float) -> void:
	strength -= decay_rate * delta
	if strength <= 0.0:
		queue_free()
		return
	modulate.a = strength
	queue_redraw()

func _draw() -> void:
	draw_circle(Vector2.ZERO, 3.0 * strength, glow_color)