extends Area2D
signal hit 
@export var speed = 400 #Set how fast the player will move in pixels/sec
#You can see the value in the inspector
var screen_size #size of the game window 




# Called when the node enters the scene tree for the first time.
func _ready():
	screen_size = get_viewport_rect().size
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
#delta is the frame length 
func _process(delta):
	var velocity = Vector2.ZERO # The player's movement vector. Initialized at (0,0)
	if Input.is_action_pressed("move_right"): #Detect whether a key is pressed, returns true 
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1

	if velocity.length() > 0:
		velocity = velocity.normalized() * speed#to avoid faster diagonal speed 
		#normalized() makes it a unit vector, just multiply by required speed then
		$AnimatedSprite2D.play() # $ is a shorthand for get_node()
		#get_node() returns the node at relative path from the current node null if it doesnt exist 
	else:
		$AnimatedSprite2D.stop()
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)
	#clamp prevents the object from leaving the screen, clamping a value means rrestricting it to a given range 
	
	if velocity.x != 0:
		$AnimatedSprite2D.animation = "walk"
		if velocity.x < 0:
			$AnimatedSprite2D.flip_h = true
		else:
			$AnimatedSprite2D.flip_h = false
	elif velocity.y != 0:
		$AnimatedSprite2D.animation = "up"
		if velocity.y < 0:
			$AnimatedSprite2D.flip_v = true
		else:
			$AnimatedSprite2D.flip_v = false
			


func _on_body_entered(Node2D): #Called when another node(enemy) enters the node(player)
	hide() # Player disappears after being hit.
	hit.emit() #emits hit signal to notify othersystems that the player has been hit 
	$CollisionShape2D.set_deferred("disabled", true)
	# Disables the collision shape AFTER the physics engine finishes this step
	# This prevents errors and avoids repeated collision detection
func start(pos):
	position = pos #reset player's position for respawn or retsart
	show() #Make the player visible again
	$CollisionShape2D.disabled = false
	# Re-enables collision so the player can interact with the world again
