extends CharacterBody2D
@onready var jogador = get_tree().get_first_node_in_group("Jogador")
var bola_dominada = false
var desaceleracao = 400
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var chutando = false
	
func _physics_process(delta: float) -> void:
	if bola_dominada:
		global_position = jogador.dominio_bola.global_position

	if not bola_dominada and not jogador.dominando:
		velocity = velocity.move_toward(Vector2.ZERO, desaceleracao * delta)
	move_and_slide()

func _on_area_bola_body_entered(body: Node2D)  -> void:
	if body.is_in_group("Jogador"):
		jogador.dominando = true
		bola_dominada = true
func chutar():
	var direcao = (get_global_mouse_position() - jogador.global_position).normalized()
	velocity = direcao * jogador.forca_chute
	chutando = false
	
