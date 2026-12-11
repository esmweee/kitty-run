extends CharacterBody2D

func _physics_process(_delta):
	$AnimatedSprite2D.play("still")
	$AnimatedSprite2D.flip_h = true
	
func npc():
	pass
