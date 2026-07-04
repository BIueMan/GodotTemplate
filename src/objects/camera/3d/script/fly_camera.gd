extends Camera3D

@export var move_speed: float = 3.0
@export var mouse_sensitivity: float = 0.003


func _ready() -> void:
  Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _unhandled_input(event: InputEvent) -> void:
  if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
    rotate_y(-event.relative.x * mouse_sensitivity)
    rotate_object_local(Vector3.RIGHT, -event.relative.y * mouse_sensitivity)

  if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
    Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

  if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
    Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _process(delta: float) -> void:
  if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
    return

  var dir := Vector3.ZERO

  var forward := Vector3(transform.basis.z.x, 0.0, transform.basis.z.z).normalized()
  var right   := Vector3(transform.basis.x.x, 0.0, transform.basis.x.z).normalized()

  if Input.is_key_pressed(KEY_W): dir -= forward
  if Input.is_key_pressed(KEY_S): dir += forward
  if Input.is_key_pressed(KEY_A): dir -= right
  if Input.is_key_pressed(KEY_D): dir += right
  if Input.is_key_pressed(KEY_E): dir += Vector3.UP
  if Input.is_key_pressed(KEY_Q): dir += Vector3.DOWN

  if dir.length_squared() > 0.0:
    position += dir.normalized() * move_speed * delta
