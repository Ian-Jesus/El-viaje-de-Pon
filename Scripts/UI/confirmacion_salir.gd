extends Popup

func _on_si_pressed() -> void:
	var parent = get_parent()
	Global.doom.emit()
	GAudio.create_2d_audio_at_location(position,SoundEffect.SOUND_EFFECT_TYPE.BOTON)
	if parent.has_method("pausarSeguir"):
		parent.pausarSeguir()
	GAudio.destroy_audio(SoundEffect.SOUND_EFFECT_TYPE.MUSICA_FONDO)
	get_tree().change_scene_to_file("uid://bns1q41lv38yg")


func _on_no_pressed() -> void:
	GAudio.create_2d_audio_at_location(position,SoundEffect.SOUND_EFFECT_TYPE.BOTON)
	visible = false
