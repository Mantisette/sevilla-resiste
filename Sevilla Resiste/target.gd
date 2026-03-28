extends Node2D

@export var max_health = 100  # Vida máxima de la iglesia
@export var hotel_texture: Texture  # Textura del hotel
var current_health: int

func _ready():
	current_health = max_health

func receive_damage(damage: int) -> void:
	current_health -= damage
	if current_health <= 0:
		convert_to_hotel()  # Convertir a hotel si la vida llega a 0

func convert_to_hotel() -> void:
	var sprite = $Sprite  # Suponiendo que hay un nodo Sprite para la iglesia
	sprite.texture = hotel_texture  # Cambiar a la textura del hotel
	end_game()  # Terminar el juego

func end_game() -> void:
	# Aquí puedes pausar el juego, mostrar un mensaje de "Game Over", etc.
	get_tree().paused = true
	print("¡El juego ha terminado!")
