extends Camera2D

@export var move_speed: float = 420.0
@export var zoom_step: float = 0.12
@export var min_zoom: float = 0.5
@export var max_zoom: float = 2.2

func _process(delta: float) -> void:
	var dir := Vector2.ZERO
	if Input.is_key_pressed(KEY_W) or Input.is_action_pressed("ui_up"): dir.y -= 1
	if Input.is_key_pressed(KEY_S) or Input.is_action_pressed("ui_down"): dir.y += 1
	if Input.is_key_pressed(KEY_A) or Input.is_action_pressed("ui_left"): dir.x -= 1
	if Input.is_key_pressed(KEY_D) or Input.is_action_pressed("ui_right"): dir.x += 1

	position += dir.normalized() * (move_speed / zoom.x) * delta

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			zoom = (zoom + Vector2.ONE * zoom_step).clamp(Vector2(min_zoom, min_zoom), Vector2(max_zoom, max_zoom))
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			zoom = (zoom - Vector2.ONE * zoom_step).clamp(Vector2(min_zoom, min_zoom), Vector2(max_zoom, max_zoom))