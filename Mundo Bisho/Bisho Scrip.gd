extends CharacterBody2D

const VELOCIDAD = 250.0
const ATTACK_DURATION = 0.2  # Duración del ataque en segundos

enum Direction { UP, DOWN, LEFT, RIGHT }
enum State { IDLE, MOVING, ATTACKING, MOVING_AND_ATTACKING }

@onready var animacion = $AnimatedSprite2D
@onready var attack_area = $AttackArea
@onready var attack_collision = $AttackArea/CollisionShape2D

var current_state = State.IDLE
var attack_cooldown = 0.5
var attack_timer = 0.0
var last_direction = Direction.DOWN  # Dirección por defecto

func _ready():
	attack_area.monitoring = false
	attack_collision.disabled = true

func _physics_process(delta):
	handle_movement(delta)
	handle_attack(delta)
	update_animation()
	move_and_slide()

func handle_movement(delta):
	var input_vector = Vector2(
		Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"),
		Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	)
	
	if input_vector != Vector2.ZERO:
		velocity = input_vector.normalized() * VELOCIDAD
		last_direction = get_movement_direction(input_vector)
		if current_state != State.ATTACKING and current_state != State.MOVING_AND_ATTACKING:
			current_state = State.MOVING
	else:
		velocity = Vector2.ZERO
		if current_state != State.ATTACKING:
			current_state = State.IDLE

func handle_attack(delta):
	if attack_timer > 0:
		attack_timer -= delta
	
	if Input.is_action_just_pressed("atacar") and attack_timer <= 0:
		start_attack()
	
	if attack_timer <= 0 and (current_state == State.ATTACKING or current_state == State.MOVING_AND_ATTACKING):
		end_attack()

func start_attack():
	if current_state == State.MOVING:
		current_state = State.MOVING_AND_ATTACKING
	else:
		current_state = State.ATTACKING
	attack_timer = attack_cooldown
	
	# Activar el área de ataque
	var attack_direction = get_attack_direction()
	position_attack_area(attack_direction)
	attack_area.monitoring = true
	attack_collision.disabled = false
	
	# Configurar un temporizador para desactivar el área de ataque
	get_tree().create_timer(ATTACK_DURATION).timeout.connect(deactivate_attack_area)

func end_attack():
	if current_state == State.MOVING_AND_ATTACKING:
		current_state = State.MOVING
	else:
		current_state = State.IDLE

func deactivate_attack_area():
	attack_area.monitoring = false
	attack_collision.disabled = true

func position_attack_area(direction):
	var offset = Vector2.ZERO
	match direction:
		Direction.UP:
			offset = Vector2(0, -30)
			attack_collision.shape.extents = Vector2(20, 30)
		Direction.DOWN:
			offset = Vector2(0, 30)
			attack_collision.shape.extents = Vector2(20, 30)
		Direction.LEFT:
			offset = Vector2(-30, 0)
			attack_collision.shape.extents = Vector2(30, 20)
		Direction.RIGHT:
			offset = Vector2(30, 0)
			attack_collision.shape.extents = Vector2(30, 20)
	attack_area.position = offset

func get_attack_direction():
	if velocity != Vector2.ZERO:
		return get_movement_direction(velocity)
	else:
		return last_direction

func update_animation():
	var direction = get_movement_direction(velocity) if velocity != Vector2.ZERO else last_direction
	
	if current_state == State.ATTACKING or current_state == State.MOVING_AND_ATTACKING:
		play_attack_animation(direction)
	else:
		play_movement_animation(direction)

func get_movement_direction(vector):
	if vector == Vector2.ZERO:
		return last_direction
	var angle = vector.angle()
	if angle < -3 * PI / 4 or angle >= 3 * PI / 4:
		return Direction.LEFT
	elif angle < -PI / 4:
		return Direction.UP
	elif angle < PI / 4:
		return Direction.RIGHT
	else:
		return Direction.DOWN

func play_movement_animation(direction):
	match direction:
		Direction.UP:
			animacion.play("BISHO AR")
		Direction.DOWN:
			animacion.play("BISHO AB")
		Direction.LEFT:
			animacion.play("BISHO IZ")
		Direction.RIGHT:
			animacion.play("BISHO DE")
		_:
			animacion.play("BISHO IDLE")

func play_attack_animation(direction):
	match direction:
		Direction.UP:
			animacion.play("BISHOCR AR")
		Direction.DOWN:
			animacion.play("BISHOCR AB")
		Direction.LEFT:
			animacion.play("BISHOCR IZ")
		Direction.RIGHT:
			animacion.play("BISHOCR DE")
		

func _on_AttackArea_body_entered(body):
	if body.has_method("take_damage"):
		body.take_damage(10)  # Asume que los enemigos tienen un método take_damage
