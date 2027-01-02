extends CharacterBody2D
signal ponDaño
signal agregarVida

@onready var mejoras: AnimatedSprite2D = $Mejoras
const BALA = preload("uid://pna8uivww3px")
@onready var mejora:Mejora = get_tree().get_first_node_in_group("mejora")

var velocidad = 550
var puede_disparar:bool = true
var invulnerabilidad:bool = false
var multi:bool = false
var rapido:bool = false
@export var vida = 5
@export var velocidadDisparo = 0.65
var oneshot:bool = false
var oneshotd:bool = false
# Nodos

@onready var camara:Camera2D = get_tree().get_first_node_in_group("camara")
@onready var pausa = get_tree().get_first_node_in_group("pausa") 
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	mejoras.visible = false

func _physics_process(_delta):
	mejora = get_tree().get_first_node_in_group("mejora")
	if Global.automatico:
		disparo()
	movimiento()
	move_and_slide()

func _process_timer(time):
	if not oneshot:
		oneshot=true
		await get_tree().create_timer(time).timeout
		print(invulnerabilidad)
		oneshot=false

func devolverVida()->int:
	return vida

func movimiento():
	var direction := Input.get_axis("izq", "der")
	if direction:
		velocity.x = direction * velocidad
	else:
		velocity.x = move_toward(velocity.x, 0, velocidad)
	if Input.is_action_pressed("ata") and puede_disparar and not Global.automatico:
		disparo()

func disparo():
	# "Muzzle" is a Marker2D placed at the barrel of the gun.
	if not oneshotd:
		oneshotd=true
		await get_tree().create_timer(0.70,false).timeout #.7
	if not oneshot:
		oneshot=true
		sprite.play("ataca")
		GAudio.create_2d_audio_at_location(position,SoundEffect.SOUND_EFFECT_TYPE.LASER)
		if multi:
			var b1 = BALA.instantiate()
			b1.iniciar($Marker2D.global_position + Vector2(40,0))
			get_tree().root.add_child(b1)
			var b2 = BALA.instantiate()
			b2.iniciar($Marker2D.global_position + Vector2(-40,0))
			get_tree().root.add_child(b2)
		var b = BALA.instantiate()
		b.iniciar($Marker2D.global_position)
		get_tree().root.add_child(b)
		puede_disparar = false
		if rapido:
			await get_tree().create_timer(velocidadDisparo/2.3,false).timeout #.75
		else:
			await get_tree().create_timer(velocidadDisparo,false).timeout #.75
		puede_disparar = true
		oneshot=false

func pon_recibe_daño():
	if not invulnerabilidad:
		if not vida <= 1:
			GAudio.create_2d_audio_at_location(position,SoundEffect.SOUND_EFFECT_TYPE.PON_DAÑO)
			sprite.play("dañado")
			pausa.pausaFrame()
		camara.trigger_shake()
		var tween = create_tween()
		for i in range(5):
			tween.tween_property(sprite,"modulate:a",0.5,.1)
			tween.tween_interval(.1)
			tween.tween_property(sprite,"modulate:a",255,.1)
			tween.tween_interval(.1)
		vida -= 1
		ponDaño.emit()
		if vida <= 0:
			Global.derrota.emit()
		invulnerabilidad = true
		await get_tree().create_timer(2.0).timeout
		invulnerabilidad = false
func finHabilidad(_sprite):
	var tween = create_tween()
	for i in range(5):
		tween.tween_property(_sprite,"modulate:a",0.1,.1)
		tween.tween_interval(.1)
		tween.tween_property(_sprite,"modulate:a",0.5,.1)
		tween.tween_interval(.1)
		GAudio.create_2d_audio(SoundEffect.SOUND_EFFECT_TYPE.POWERUPFINAL)
	GAudio.create_2d_audio(SoundEffect.SOUND_EFFECT_TYPE.POWERUPFINAL)
	await tween.finished

func habilidad(animatedSprite:AnimatedSprite2D,tiempo:float,tipo):
	var tiempo1 = tiempo - 2.0
	animatedSprite.visible = true
	match tipo:
		mejora.tipo.INICIAL:pass
		mejora.tipo.BARRERA:
			animatedSprite.play("barrera")
			invulnerabilidad = true
			await get_tree().create_timer(tiempo1).timeout
			await finHabilidad(animatedSprite)
			invulnerabilidad = false
		mejora.tipo.MULTIDISPARO:
			animatedSprite.play("multidisparo")
			multi = true
			await get_tree().create_timer(tiempo1).timeout
			await finHabilidad(animatedSprite)
			multi = false
		mejora.tipo.RAPIDO:
			animatedSprite.play("rapido")
			rapido = true
			await get_tree().create_timer(tiempo1).timeout
			await finHabilidad(animatedSprite)
			rapido = false
		mejora.tipo.VIDA:
			animatedSprite.play("vida")
	animatedSprite.visible = false

func sumarVida():
	vida+=1
	agregarVida.emit()
	if vida >= 9:
		ControladorLogros.desbloquear_logro.emit(3)

func activar_mejora(body):
	var tipoBox = mejora.devolver_tipo()
	match (mejora.devolver_tipo_actual()):
		tipoBox.INICIAL:pass
		tipoBox.BARRERA:habilidad(mejoras,5.0,mejora.tipo.BARRERA)
		tipoBox.MULTIDISPARO:habilidad(mejoras,10.0,mejora.tipo.MULTIDISPARO)
		tipoBox.RAPIDO:habilidad(mejoras,10.0,mejora.tipo.RAPIDO)
		tipoBox.VIDA:sumarVida()
	if body.has_method("destruir"):
		body.destruir()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == mejora:
		GAudio.create_2d_audio_at_location(position,SoundEffect.SOUND_EFFECT_TYPE.POWERUP)
		activar_mejora(body)
	else:
		print("body: ", body, " mejora: ", mejora)
		pon_recibe_daño()
		if body.is_in_group("enemigo2"):
			return
		if body.has_method("destruir"):
			body.destruir()
