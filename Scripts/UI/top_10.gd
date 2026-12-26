extends Control

var dicc:Dictionary = ControladorPuntuacion.top10
@onready var numeros:Array[Label]= [$HBoxContainer/Numero/top1, $HBoxContainer/Numero/top2, $HBoxContainer/Numero/top3, $HBoxContainer/Numero/top4, $HBoxContainer/Numero/top5, $HBoxContainer/Numero/top6, $HBoxContainer/Numero/top7, $HBoxContainer/Numero/top8, $HBoxContainer/Numero/top9, $HBoxContainer/Numero/top10]
@onready var nombres:Array[Label] = [$HBoxContainer/Nombres/top1, $HBoxContainer/Nombres/top2, $HBoxContainer/Nombres/top3, $HBoxContainer/Nombres/top4, $HBoxContainer/Nombres/top5, $HBoxContainer/Nombres/top6, $HBoxContainer/Nombres/top7, $HBoxContainer/Nombres/top8, $HBoxContainer/Nombres/top9, $HBoxContainer/Nombres/top10]
@onready var puntuaciones:Array[Label] = [$HBoxContainer/Puntuaciones/top1, $HBoxContainer/Puntuaciones/top2, $HBoxContainer/Puntuaciones/top3, $HBoxContainer/Puntuaciones/top4, $HBoxContainer/Puntuaciones/top5, $HBoxContainer/Puntuaciones/top6, $HBoxContainer/Puntuaciones/top7, $HBoxContainer/Puntuaciones/top8, $HBoxContainer/Puntuaciones/top9, $HBoxContainer/Puntuaciones/top10]
var contador = 0

func _ready() -> void:
	for nombre in nombres:
		contador+=1
		nombre.text = dicc[str(contador)]["nombre"]
	contador = 0
	for puntuacion in puntuaciones:
		contador+=1
		puntuacion.text = str(dicc[str(contador)]["puntuacion"])

func _on_reiniciar_pressed() -> void:
	Global.reiniciar.emit()
	if Global.infinito:
		get_tree().change_scene_to_file( "uid://bkaraam4me3nv")
	else:
		get_tree().change_scene_to_file("uid://36p6jvu502qk")

func _on_salir_pressed() -> void:
	get_tree().change_scene_to_file("uid://bns1q41lv38yg")
