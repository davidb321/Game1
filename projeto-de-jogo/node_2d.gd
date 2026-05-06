extends Node2D
@export var speed = 0
var vector = Vector2.ZERO
var coins = 0

func _ready() -> void:
	$Area2D2.position = Vector2(randi_range(30,450),randi_range(30,690))
	$Area2D2/AnimatedSprite2D.play("default")

func _physics_process(delta: float) -> void:
	vector = Input.get_vector("esquerda", "direita", "cima", "baixo", 0.2)
	$Area2D.position = $Area2D.position + (vector*speed*delta)
	if vector!=Vector2.ZERO :
		$Area2D/AnimatedSprite2D.play("Walk", 1, false)
	else:
		$Area2D/AnimatedSprite2D.play("Idle", 1, false)
	if vector.x>=0:
		$Area2D/AnimatedSprite2D.flip_h = true
	else:
		$Area2D/AnimatedSprite2D.flip_h = false
func reposcoinsack():
	$Area2D2.position = Vector2(randi_range(30,450),randi_range(30,690))
	print($Area2D.position)

	
func _on_area_2d_area_entered(_area: Area2D) -> void:
	coins = coins+1
	$Label.text = "Coins: "+str(coins)
	reposcoinsack()
