extends Control
@onready var logro: TextureRect = $HBoxContainer/Panel/imagenLogro
@onready var desbloqueado: Label = $HBoxContainer/VBoxContainer/desbloqueado
@onready var descripcion: Label = $HBoxContainer/VBoxContainer/descripcion
var dicc = {
	"titulo":"",
	"texto":"",
	"imagenUID":"",
	"desbloqueado":"",
	"indice":""
}

func iniciar(_dicc:Dictionary,indice:int):
	dicc = _dicc
	dicc["indice"] = indice
	print("logro inicializado: ",dicc)

func _ready() -> void:
	await animacion_logro()
	destruir()

func animacion_logro():
	if not dicc["desbloqueado"]:
		ControladorLogros.set_desbloqueado_dicc(true,dicc["indice"])
		ControladorLogros.guardar_logros()
		desbloqueado.text = dicc["titulo"]
		descripcion.text = dicc["texto"]
		logro.texture = load(dicc["imagenUID"])
		var tween = create_tween()
		tween.tween_property(self,"position:y",60,1)
		GAudio.create_2d_audio(SoundEffect.SOUND_EFFECT_TYPE.ACHIEVEMENT)
		tween.tween_interval(4.0)
		tween.tween_property(self,"position:y",-100,1)
		await tween.finished
func destruir():
	queue_free()
