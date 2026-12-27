extends CharacterBody2D

const START_POSITION = Vector2(100, 400)

@export var gravity := 1000.0
@export var maximum := 600.0
@export var flap_strength := -550.0

var flying := false
var falling := false

func _ready() -> void:
	start_game()
	
func start_game():
	$Bird.play("fall")
	falling = false
	flying = false
	position = START_POSITION
	set_rotation(0)

func _physics_process(delta: float) -> void:
	if flying or falling:
		velocity.y += gravity * delta
		if velocity.y > maximum:
			velocity.y = maximum
		
		if velocity.y > 0:
			flying = false
			falling = true
		
		if flying:
			set_rotation(deg_to_rad(velocity.y * 0.05))
		elif falling:
			set_rotation(deg_to_rad(velocity.y * 0.05))
		
		move_and_collide(velocity * delta)

func flap():
	flying = true
	$Bird.play("fly")
	falling = false
	velocity.y = flap_strength
	await get_tree().create_timer(0.3).timeout
	$Bird.play("fall")
