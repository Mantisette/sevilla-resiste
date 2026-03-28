extends Node2D

@export var enemigo_scene: PackedScene # Asigna la escena del enemigo desde el editor
@export var enemy_spawn_point: Node2D  # Asigna el nodo de generación desde el editor (Node2D)
@export var time_between_hordes = 10.0  # Tiempo entre cada horda (en segundos)
@export var enemies_per_horde = 5  # Número de enemigos por horda
@export var spawn_offset = Vector2(50, 0)  # Distancia entre enemigos en la fila

var horde_timer: Timer  # Referencia al temporizador de las hordas

func _ready() -> void:
	# Obtener el temporizador que ya añadiste a la escena
	horde_timer = $HordeTimer
	
	
	


# Esta función se llama cada vez que el temporizador llega a 0
func _on_horde_timeout() -> void:
	print("Generando una nueva horda...")
	
	# Generar los enemigos en fila
	for i in range(enemies_per_horde):
		var enemigo_instance = enemigo_scene.instantiate()  # Crear una instancia de la escena del enemigo
		
		# Posicionar los enemigos en fila con un desplazamiento
		enemigo_instance.position = enemy_spawn_point.position + Vector2(i * spawn_offset.x, i * spawn_offset.y)
		
		# Agregar el enemigo a la escena principal
		add_child(enemigo_instance)
