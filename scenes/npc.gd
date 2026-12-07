extends CharacterBody2D

const speed = 25
var current_state = still

var start_pos
var dir = Vector2.RIGHT

var is_roaming = true
var is_chatting = false

var player
var player_in_chat_zone = false

enum {
	still,
	new_dir,
	move
}

func _ready():
	randomize()
	start_pos = position
func _process(delta):
	if current_state == 0 or current_state == 1:
		$AnimatedSprite2D.play("still")
	elif current_state == 2 and !is_chatting:
		if dir.x == -1:
			$AnimatedSprite2D.play("walk") #walking to the left
		if dir.x == 1:
			$AnimatedSprite2D.play("walk") #walking to the right
		
	
