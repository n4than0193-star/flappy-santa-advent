extends Node2D

@export var pipe_timer := 100.0
@export var pipe_range := 200.0
@export var scrolling_speed := 4
@export var ground_height: int


var death := false
var game_running := false
var pipes : Array
var screen: Vector2i
var scroll
var score

func _ready() -> void:
	screen = get_window().size
	new_game()

func new_game():
	game_running = false
	death = false
	score = 0
	scroll = 0
	$bird.start_game()

func _input(event: InputEvent):
	if death == false:
		if event.is_action_pressed("Flap"):
			if game_running == false:
				start_game()
			else:
				$bird.flap()


func start_game():
	game_running = true
	$bird.flying = true
	$bird.flap()

func _process(delta: float) -> void:
	if game_running:
		scroll += scrolling_speed
		
		if scroll >= screen.x:
			scroll = 0
		
		$ground.position.x = -scroll
	
