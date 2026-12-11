extends Popup


func _on_si_pressed() -> void:
	GAudio.create_2d_audio_at_location(position,SoundEffect.SOUND_EFFECT_TYPE.BOTON)
	Global.guardar_max_puntuacion()
	get_tree().quit()

func _on_no_pressed() -> void:
	GAudio.create_2d_audio_at_location(position,SoundEffect.SOUND_EFFECT_TYPE.BOTON)
	visible = false
