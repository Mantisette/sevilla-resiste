class_name Menu
extends Control

# Variable para almacenar el nombre del jugador
var player_name = ""

# Función cuando se presiona el botón "Jugar"
func _on_comenzar_pressed():
	get_tree().change_scene_to_file("res://Sevilla Resiste/main.tscn")  # Define la ruta de la escena
	

# Función cuando se presiona el botón "Opciones"
func _on_opciones_pressed() -> void:
	get_tree().change_scene_to_file("res://opciones.tscn")  # Cambiar a la escena de opciones

# Función cuando se presiona el botón "Salir"
func _on_salir_pressed() -> void:
	get_tree().quit()  # Cerrar el juego
