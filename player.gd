# player.gd
extends CharacterBody2D

# --- VARIÁVEIS PARA OS TESTES ---
var is_dead = false
var score = 0
var controls_inverted = false
var WALL_JUMP_PUSHBACK = 200.0

# --- FUNÇÕES PARA OS TESTES ---
func take_damage():
	is_dead = true

func add_score(amount):
	score += amount
	
func apply_inversion():
	controls_inverted = true

# (Vamos simular que 'wall_direction' é -1 para esquerda, 1 para direita)
func perform_wall_jump(wall_direction):
	# Aplica pulo vertical
	velocity.y = JUMP_VELOCITY
	# Aplica empurrão horizontal para longe da parede
	velocity.x = wall_direction * WALL_JUMP_PUSHBACK

# --- CÓDIGO PADRÃO DO JOGADOR ---
const SPEED = 300.0
const JUMP_VELOCITY = -400.0

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
