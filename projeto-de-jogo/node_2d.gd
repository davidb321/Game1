extends Node2D
@export var speed = 0
var vector = Vector2.ZERO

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
	print(vector)
