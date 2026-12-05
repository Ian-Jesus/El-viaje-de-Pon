extends Control

func _ready() -> void:
	Global.cargar_max_puntuacion()

func _on_iniciar_pressed() -> void:
	get_tree().change_scene_to_file("uid://11gn60upxtxv")

func _on_opciones_pressed() -> void:
	get_tree().change_scene_to_file("uid://dcigxps7xjncl")

func _on_salir_pressed() -> void:
	Global.guardar_max_puntuacion()
	get_tree().quit()
	# no se que tan necesario sea pero queda como un ultimo punto de guardado
	
