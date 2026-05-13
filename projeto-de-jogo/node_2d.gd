extends Node2D
@export var speed = 0
@export var moeda_scene = load("res://moeda.tscn")
var vector = Vector2.ZERO
var coins = 0


func _physics_process(delta: float) -> void:
	$Area2D.position.x = clamp($Area2D.position.x, 0, 480)
	$Area2D.position.y = clamp($Area2D.position.y, 0, 720)
	vector = Input.get_vector("esquerda", "direita", "cima", "baixo", 0.2)
	$Area2D.position = $Area2D.position + (vector*speed*delta)
	if vector!=Vector2.ZERO :
		$Area2D/AnimatedSprite2D.play("Walk", 1, false)
		#To tentando ajeitar o Spawncoins() ainda por isso ta no IF de andar
		spawncoins()
		print(get_tree().get_nodes_in_group("moedas"))
	else:
		$Area2D/AnimatedSprite2D.play("Idle", 1, false)
	if vector.x>=0:
		$Area2D/AnimatedSprite2D.flip_h = true
	else:
		$Area2D/AnimatedSprite2D.flip_h = false

func spawncoins():
	var c = moeda_scene.instantiate()
	add_child(c)

func picked():
	coins = coins+1
	$Label.text = "Coins: "+str(coins)


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("moedas"):
		picked()
