extends CharacterBody2D

class_name PlayerControll

const SPEED = 250
const JUMP_VELOCITY = -400

# Gravity diambil dari project settings (standar Godot)
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

var direction = 0

func _physics_process(delta):
	# Tambah gravity kalau tidak di tanah
	if not is_on_floor():
		velocity.y += gravity * delta

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Gerak kiri/kanan
	direction = Input.get_axis("move_left", "move_right")
	if direction != 0:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
