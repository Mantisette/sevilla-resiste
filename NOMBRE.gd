extends Control

# Variable para almacenar el nombre del jugador
var player_name = ""


func _on_jugar_pressed():
	player_name = $VBoxContainer/LineEditName.text  # Obtiene el nombre del jugador
	if player_name != "":
		print("Nombre del jugador:", player_name)
		start_game()
	else:
		$VBoxContainer/Label.text = "Por favor, ingresa tu nombre."  

func start_game():
	get_tree().change_scene_to_file("res://Sevilla Resiste/main.tscn")  



func _on_opciones_pressed() -> void:
	get_tree().change_scene_to_file("res://opciones.tscn")


func _on_salir_pressed() -> void:
	get_tree().salir
