extends Node2D
@export var speed = 0
@export var moeda_scene = load("res://Entrega 10/moeda.tscn")
var NumOfCoins = 0
var vector = Vector2.ZERO
var coins = 0
var level = 0
var playing = false



func _physics_process(delta: float) -> void:
	if playing == true:
		$Area2D.position.x = clamp($Area2D.position.x, 0, 480)
		$Area2D.position.y = clamp($Area2D.position.y, 0, 720)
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

func spawncoins():
	if playing == true:
		var c = moeda_scene.instantiate()
		$Coins.add_child(c)

func picked():
	coins = coins+1
	if (coins>10):
		coins = 0
		level = level+1
	NumOfCoins = NumOfCoins-1
	$Hud.coins = "Coins: " + str(coins)
	$Hud.level = "Level: " + str(level)





func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("moedas"):
		picked()
		NumOfCoins = NumOfCoins+1
		print(NumOfCoins)


func _on_timer_timeout() -> void:
	print($Coins.get_child_count())
	if ($Coins.get_child_count()<=level):
		spawncoins()


func _on_hud_start_game() -> void:
	playing = true
