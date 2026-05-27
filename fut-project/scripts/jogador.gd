extends CharacterBody2D
@onready var dominio_bola = $"Domínio_bola"
@onready var animacao_jogador = $jogador_animation
var max_speed = 1000
var SPEED = 800
var direcao = Vector2.ZERO
var forca_chute = 0
var maxima_potencia = 3000
var andando = false
var dominando = false
var chute_anim = false
var chute_anim2 = false
@onready var bola = get_tree().get_first_node_in_group("bola")
const carregamento_chute = 2000
		
func _physics_process(delta: float) -> void:
	if not bola.chutando:
		if Input.is_action_pressed("chute"):
			chute_anim = true
			chute_anim2 = false
			if dominando and bola.bola_dominada:
				forca_chute += carregamento_chute * delta
				if forca_chute >= maxima_potencia:
					forca_chute = maxima_potencia
			
		if Input.is_action_just_released("chute"):
			chute_anim = false
			chute_anim2 = true
			if forca_chute >= 1:
				bola.chutando = true
				dominando = false
				bola.bola_dominada = false
				bola.chutar()
				forca_chute = 0
	mover()
	rotacao()
	move_and_slide()
	print(forca_chute)
	correr()
	print(SPEED)
func mover():
	direcao = Input.get_vector("esquerda","direita","cima","baixo")
	velocity = direcao * SPEED
	animation()
func rotacao():
	look_at(get_global_mouse_position())
func animation():
	if chute_anim:
		animacao_jogador.play("chute")
		
		return
	if chute_anim2:
		animacao_jogador.play("chutando")
		await animacao_jogador.animation_finished
		chute_anim2 = false
	if direcao != Vector2.ZERO:
		animacao_jogador.play("andar")
	else:
		animacao_jogador.play("RESET")
	
func correr():
	if Input.is_action_pressed("correr"):
		SPEED += 10
		if SPEED >= max_speed:
			SPEED = max_speed

	else:
		SPEED = 800
