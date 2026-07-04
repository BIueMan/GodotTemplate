extends Camera2D

@export var move_speed: float = 300.0
@export var zoom_speed: float = 1.0
@export var zoom_min: float = 0.2
@export var zoom_max: float = 5.0


func _process(delta: float) -> void:
  var dir := Vector2.ZERO

  if Input.is_key_pressed(KEY_W): dir.y -= 1.0
  if Input.is_key_pressed(KEY_S): dir.y += 1.0
  if Input.is_key_pressed(KEY_A): dir.x -= 1.0
  if Input.is_key_pressed(KEY_D): dir.x += 1.0

  if dir.length_squared() > 0.0:
    position += dir.normalized() * move_speed * delta

  var zoom_dir := 0.0
  if Input.is_key_pressed(KEY_E): zoom_dir -= 1.0
  if Input.is_key_pressed(KEY_Q): zoom_dir += 1.0

  if zoom_dir != 0.0:
    var factor: float = 1.0 + zoom_dir * zoom_speed * delta
    zoom = (zoom * factor).clamp(Vector2.ONE * zoom_min, Vector2.ONE * zoom_max)
