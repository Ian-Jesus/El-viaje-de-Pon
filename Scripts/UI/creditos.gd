extends Control

@onready var creditos: VBoxContainer = $VBoxContainer
@onready var gracias: Label = $Gracias
var segundos:int = false
var x2:bool= false
func _ready() -> void:
	mostrar_creditos()
func mostrar_creditos():
	gracias.modulate.a = 0
	GAudio.create_2d_audio(SoundEffect.SOUND_EFFECT_TYPE.MUSICA_FONDO)
	var tween = create_tween()
	tween.tween_property(creditos,"position:y",-5200,120)
	await get_tree().create_timer(115.0).timeout
	var tween2 = create_tween()
	tween2.tween_property(gracias,"modulate:a",1,3.0)
	await get_tree().create_timer(5.0).timeout
	get_tree().change_scene_to_file("uid://bns1q41lv38yg")
	if not x2:
		ControladorLogros.desbloquear_logro.emit(1)
	else:
		ControladorLogros.desbloquear_logro.emit(2)

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		GAudio.destroy_audio(SoundEffect.SOUND_EFFECT_TYPE.MUSICA_FONDO)
		get_tree().change_scene_to_file("uid://bns1q41lv38yg")
	elif Input.is_action_pressed("ui_accept"):
		Engine.time_scale = 2.5
		x2 = true
	elif Input.is_action_just_released("ui_accept"):
		Engine.time_scale = 1.0
