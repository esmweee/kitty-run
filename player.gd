extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -350.0

# variables
var blackcat_in_range = false
var in_fish_detect = false
var found_blackcat_item = false

@onready var animated_sprite = $AnimatedSprite2D #remember ts

func _physics_process(delta: float) -> void:
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
		animated_sprite.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	move_and_slide()
	
	#animated thinf
	if not is_on_floor():
		animated_sprite.play("jumping")
	elif direction:
		animated_sprite.play("moving")
	else:
		animated_sprite.play("still")
		
# cat and fish detection

	if Input.is_action_just_pressed("interact"):
		global.found_blackcat_item = true

	if blackcat_in_range == true:
		if Input.is_action_just_pressed("interact"):
			DialogueManager.show_example_dialogue_balloon(load("res://dialogues/intro_black_cat.dialogue"), "start")
			return
			
	if found_blackcat_item == true:
		if Input.is_action_just_pressed("interact"):
			DialogueManager.show_example_dialogue_balloon(load("res://dialogues/intro_black_cat.dialogue"), "found_fish")
			return
			
func _on_detection_area_body_entered(body):
	if body.has_method("npc"):
		blackcat_in_range = true


func _on_detection_area_body_exited(body):
	if body.has_method("npc"):
		blackcat_in_range = false
		
func player():
	pass

func _on_fishdetect_body_entered(body):
	if body.has_method("player"):
		in_fish_detect = true


func _on_fishdetect_body_exited(body):
	if body.has_method("player"):
		in_fish_detect = false
