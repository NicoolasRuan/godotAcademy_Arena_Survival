extends CharacterBody2D

signal shoot
signal follow_position

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var direction: Vector2
var last_direction: Vector2

const max_screen_width = 1152
const max_screen_heigth = 648


func _physics_process(delta: float) -> void:

	# Handle shoot.
	if Input.is_action_just_pressed("shoot"):
		shoot.emit(position, last_direction)

	direction = Input.get_vector("left_move", "right_move", "up_move", "down_move")
	
	if direction:
		velocity = direction * SPEED
		last_direction = direction
	else:
		velocity = Vector2.ZERO

	move_and_slide()
	follow_position.emit(position)
	
	
	#nao deixa o personagem sair da arena (eu fiz sozinho hehe)
	position = position.clamp(Vector2.ZERO, Vector2(max_screen_width, max_screen_heigth))
	
