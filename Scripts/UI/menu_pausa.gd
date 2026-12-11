extends CanvasLayer
@onready var confSalir: Popup = $confirmacionSalir
@onready var confReiniciar: Popup = $confirmacionReiniciar

func _ready() -> void:
	visible = false
	confSalir.visible = false

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("pausa"):
		pausarSeguir()

func pausaFrame():
	get_tree().paused = true
	await get_tree().create_timer(0.25).timeout
	get_tree().paused = false

func pausarSeguir():
	get_tree().paused = not get_tree().paused
	visible = not visible

func _on_opciones_pressed() -> void:
	GAudio.create_2d_audio(SoundEffect.SOUND_EFFECT_TYPE.BOTON)
	get_tree().change_scene_to_file("uid://dcigxps7xjncl")

func _on_salir_pressed() -> void:
	GAudio.create_2d_audio(SoundEffect.SOUND_EFFECT_TYPE.BOTON)
	confSalir.visible = true

func _on_jugar_pressed() -> void:
	GAudio.create_2d_audio(SoundEffect.SOUND_EFFECT_TYPE.BOTON)
	pausarSeguir()

func _on_reiniciar_pressed() -> void:
	GAudio.create_2d_audio(SoundEffect.SOUND_EFFECT_TYPE.BOTON)
	confReiniciar.visible = true
