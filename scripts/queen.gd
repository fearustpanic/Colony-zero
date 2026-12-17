extends Node2D
class_name QueenUnit

@export var faction: AntUnit.Faction = AntUnit.Faction.PLAYER_COLONY
@export var max_health: float = 500.0
var health: float

signal queen_died(faction: AntUnit.Faction)

func _ready() -> void:
	health = max_health
	add_to_group("queens")

func take_damage(amount: float) -> void:
	health -= amount
	if health <= 0.0:
		emit_signal("queen_died", faction)
		queue_free()

func _draw() -> void:
	var queen_color := Color(1.6, 1.25, 0.4) if faction == AntUnit.Faction.PLAYER_COLONY else Color(2.0, 0.2, 0.15)
	draw_circle(Vector2(-10, 0), 11.0, queen_color)
	draw_circle(Vector2(2, 0), 6.5, queen_color)
	draw_circle(Vector2(11, 0), 6.0, queen_color)