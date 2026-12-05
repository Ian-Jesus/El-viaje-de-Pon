extends Popup


func _on_si_pressed() -> void:
	Global.guardar_max_puntuacion()
	get_tree().quit()

func _on_no_pressed() -> void:
	visible = false
