extends Popup

func _on_si_pressed() -> void:
	GAudio.create_2d_audio_at_location(position,SoundEffect.SOUND_EFFECT_TYPE.BOTON)
	var parent = get_parent()
	if parent.has_method("pausarSeguir"):
		parent.pausarSeguir()
	Global.reiniciar.emit()
	get_tree().change_scene_to_file( "uid://36p6jvu502qk")

func _on_no_pressed() -> void:
	GAudio.create_2d_audio_at_location(position,SoundEffect.SOUND_EFFECT_TYPE.BOTON)
	visible = false
