extends Control

func _ready() -> void:
	ControladorPuntuacion.cargar_max_puntuacion()
#	ControladorLogros.crear_logro(1)

func _on_jugar_pressed() -> void:
	GAudio.create_2d_audio(SoundEffect.SOUND_EFFECT_TYPE.BOTON)
	#get_tree().change_scene_to_file("uid://11gn60upxtxv") # Prólogo
	Global.reiniciar.emit()
	get_tree().change_scene_to_file("uid://b1p6tj53lj6a0") # Menu Juego
	# get_tree().change_scene_to_file( "uid://36p6jvu502qk") # Juego


func _on_opciones_pressed() -> void:
	GAudio.create_2d_audio(SoundEffect.SOUND_EFFECT_TYPE.BOTON)
	get_tree().change_scene_to_file("uid://dcigxps7xjncl")

func _on_salir_pressed() -> void:
	GAudio.create_2d_audio(SoundEffect.SOUND_EFFECT_TYPE.BOTON)
	ControladorPuntuacion.guardar_max_puntuacion()
	get_tree().quit()
	# no se que tan necesario sea pero queda como un ultimo punto de guardado

func _on_creditos_pressed() -> void:
	GAudio.create_2d_audio(SoundEffect.SOUND_EFFECT_TYPE.BOTON)
	get_tree().change_scene_to_file("uid://b15cbht3i0m87")


func _on_check_box_toggled(estado: bool) -> void:
	if estado:
		Global.automatico = true
	else:
		Global.automatico = false
