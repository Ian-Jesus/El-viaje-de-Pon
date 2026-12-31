extends Node
const max_punt = "user://max_punt.dat"
const max_punt_legacy = "res://max_punt.dat"
const max_top10 = "user://max_top10.dat"
const max_top10_legacy = "res://max_top10.dat"
signal enemigo_destruido(_puntos:int)
signal derrota
signal victoria
signal reiniciar
signal aumentarDificultad(nivelDificultad:int)
signal doom
var infinito:bool = false
var automatico:bool = false
var oneshot:bool=false
var tiempo:int = 0
var nombre:String = ""
var juego_terminado: bool = false
var minutos = 0
var segundos = 0


func _ready() -> void:
	derrota.connect(_derrota)
	victoria.connect(_victoria)
	reiniciar.connect(_reiniciar)

func _process_timer(time):
	if not oneshot:
		oneshot=true
		await get_tree().create_timer(time).timeout
		print("-")
		oneshot=false

func _reiniciar():
	doom.emit()
	GAudio.destroy_audio(SoundEffect.SOUND_EFFECT_TYPE.MUSICA_FONDO)
	GAudio.create_2d_audio(SoundEffect.SOUND_EFFECT_TYPE.MUSICA_FONDO)
func _victoria():
	if juego_terminado:
		return
	juego_terminado = true
#	get_tree().change_scene_to_file("uid://ckoiffb6wcmpj")
	doom.emit()
	call_deferred("_cambiar_escena_v")

func _derrota():
	if juego_terminado:
		return
	juego_terminado = true
	doom.emit()
	call_deferred("_cambiar_escena_d")

func _cambiar_escena_v():
	get_tree().change_scene_to_file("uid://b71q1rtiudscd")
	
func _cambiar_escena_d():
	get_tree().change_scene_to_file("uid://b8gi5dfubn3ib")
