extends CharacterBody2D
class_name AntUnit

enum Faction { PLAYER_COLONY, FIRE_ANTS }
enum State { FORAGING, RETURNING_FOOD, FIGHTING, EVACUATING }

@export var faction: Faction = Faction.PLAYER_COLONY
@export var move_speed: float = 95.0
@export var health: float = 100.0

var state: State = State.FORAGING
var move_dir: Vector2 = Vector2.RIGHT
var wander_timer: float = 0.0
var pheromone_timer: float = 0.0

signal dropped_pheromone(pos: Vector2, f_type: Faction)

func _ready() -> void:
	add_to_group("ants")
	move_dir = Vector2.RIGHT.rotated(randf() * TAU)

func _physics_process(delta: float) -> void:
	wander_timer -= delta
	if wander_timer <= 0.0:
		move_dir = move_dir.rotated(randf_range(-0.9, 0.9)).normalized()
		wander_timer = randf_range(0.6, 1.8)

	velocity = move_dir * move_speed
	rotation = move_dir.angle()
	move_and_slide()

	pheromone_timer -= delta
	if pheromone_timer <= 0.0:
		emit_signal("dropped_pheromone", global_position, faction)
		pheromone_timer = 0.45

func take_damage(amount: float) -> void:
	health -= amount
	if health <= 0.0:
		queue_free()

func _draw() -> void:
	# Warna sedikit di atas 1.0 (HDR) agar memicu efek glow halus
	var body_color := Color(1.3, 0.95, 0.45) if faction == Faction.PLAYER_COLONY else Color(1.8, 0.25, 0.2)
	draw_circle(Vector2(-5, 0), 4.5, body_color) # Abdomen
	draw_circle(Vector2(0, 0), 3.0, body_color)  # Thorax
	draw_circle(Vector2(5, 0), 3.2, body_color)  # Kepala