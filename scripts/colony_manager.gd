extends Node2D

@export var initial_workers: int = 5
var mushroom_food: float = 50.0
var is_game_over: bool = false
var is_victory: bool = false

func _ready() -> void:
	_spawn_start_colony()
	_spawn_enemy_queen(Vector2(520, -240))

func _spawn_start_colony() -> void:
	var queen := QueenUnit.new()
	queen.faction = AntUnit.Faction.PLAYER_COLONY
	queen.position = Vector2.ZERO
	queen.queen_died.connect(_on_queen_died)
	add_child(queen)

	for i in range(initial_workers):
		var angle := (TAU / initial_workers) * i
		_spawn_ant(Vector2.RIGHT.rotated(angle) * 42.0, AntUnit.Faction.PLAYER_COLONY)

func _spawn_enemy_queen(pos: Vector2) -> void:
	var enemy_queen := QueenUnit.new()
	enemy_queen.faction = AntUnit.Faction.FIRE_ANTS
	enemy_queen.position = pos
	enemy_queen.queen_died.connect(_on_queen_died)
	add_child(enemy_queen)

	for i in range(3):
		_spawn_ant(pos + Vector2(randf_range(-40, 40), randf_range(-40, 40)), AntUnit.Faction.FIRE_ANTS)

func _spawn_ant(pos: Vector2, faction: AntUnit.Faction) -> void:
	var ant := AntUnit.new()
	ant.faction = faction
	ant.position = pos
	ant.dropped_pheromone.connect(_on_ant_dropped_pheromone)
	add_child(ant)

func _on_ant_dropped_pheromone(pos: Vector2, faction: AntUnit.Faction) -> void:
	var p := PheromoneNode.new()
	p.position = pos
	p.glow_color = Color(0.25, 1.5, 1.8, 0.65) if faction == AntUnit.Faction.PLAYER_COLONY else Color(1.8, 0.3, 0.2, 0.65)
	add_child(p)

func _on_queen_died(faction: AntUnit.Faction) -> void:
	if faction == AntUnit.Faction.PLAYER_COLONY:
		is_game_over = true
		print("GAME OVER: Ratu kolonimu gugur.")
	else:
		is_victory = true
		print("VICTORY: Ratu Semut Api tumbang! Fase semut bersayap dimulai.")