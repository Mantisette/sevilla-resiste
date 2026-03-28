extends CharacterBody2D

@export var velocidad = 100  # Velocidad de movimiento
@onready var path_follow = $"../PathFollow2D"  # Nodo PathFollow2D del camino

# Se ejecuta cada frame
func _physics_process(delta):
	seguir_camino(delta)

# Función para seguir el camino
func seguir_camino(delta):
	if path_follow.progress < 1.0:  # Verifica si no ha llegado al final del camino
		path_follow.progress += velocidad * delta  # Mueve al enemigo a lo largo del camino
		global_position = path_follow.position  # Actualiza la posición del enemigo a la del PathFollow2D
	else:
		print("Enemigo ha alcanzado su meta")  # Acción cuando el enemigo llega al final
		# Aquí puedes añadir lógica adicional cuando el enemigo llegue al final
