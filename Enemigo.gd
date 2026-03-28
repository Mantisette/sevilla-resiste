class_name Enemigo
extends Node2D

@export var speed = 100
@export var health = 100
@export var defense = 5
@export var attack_power = 10
@export var target: Node  # El objetivo al que atacará
@export var timer_duration = 5.0  # Duración del temporizador

var action_timer: Timer  # Temporizador para las acciones

func _ready() -> void:
	# Crear el temporizador y agregarlo como hijo del nodo
	action_timer = Timer.new()
	action_timer.set_wait_time(timer_duration)
	action_timer.one_shot = true  # Para que se ejecute una vez (puedes cambiar esto si deseas que se repita)
	add_child(action_timer)
	
	# Conectar la señal de timeout al método _on_timer_timeout
	action_timer.timeout.connect(self._on_timer_timeout)

	# Iniciar el temporizador automáticamente al comenzar el juego
	action_timer.start()

# Función que se ejecuta cuando el temporizador llega a 0
func _on_timer_timeout() -> void:
	print("El temporizador ha terminado para este enemigo.")
	attack_target()  # Llamar a la función de ataque cuando el temporizador termine

func _process(delta: float) -> void:
	var path_follow = get_parent() as PathFollow2D
	if path_follow:
		path_follow.set_progress(path_follow.get_progress() + speed * delta)

		if path_follow.progress_ratio >= 1.0:
			attack_target()
			queue_free()

func attack_target() -> void:
	if target:
		if target.has_method("receive_damage"):
			target.receive_damage(attack_power)
		else:
			print("El objetivo no puede recibir daño.")
	else:
		print("No hay objetivo asignado.")

func receive_damage(amount: int) -> void:
	var actual_damage = amount - defense
	if actual_damage > 0:
		health -= actual_damage
	if health <= 0:
		die()

func die() -> void:
	queue_free()
