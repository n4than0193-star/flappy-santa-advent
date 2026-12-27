extends Node2D

@export var pipe_scene := preload("res://scenes/pipe.tscn")
@export var main_menu := preload("res://scenes/main_menu.tscn")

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
	ground_height = $ground.get_node("tempsprite").size.y - 200
	new_game()

func new_game():
	game_running = false
	death = false
	score = 0
	scroll = 0
	pipes.clear()
	make_pipe()
	$"gui/death screen".hide()
	$bird.start_game()

func _input(event: InputEvent):
	if death == false:
		if event.is_action_pressed("Flap"):
			if game_running == false:
				start_game()
			else:
				$bird.flap()
				check_top()


func start_game():
	game_running = true
	$bird.flying = true
	$bird.flap()
	$pipe_timer.start()

func _process(_delta: float) -> void:
	if game_running:
		scroll += scrolling_speed
		
		if scroll >= screen.x:
			scroll = 0
		
		$ground.position.x = -scroll
		for pipe in pipes:
			pipe.position.x -= scrolling_speed
	


func _on_pipe_timer_timeout() -> void:
		make_pipe()

func make_pipe():
	var pipe = pipe_scene.instantiate()
	pipe.position.x = screen.x + pipe_timer
	var playable_height = screen.y - ground_height
	pipe.position.y = (playable_height / 2.0) + randf_range(-pipe_range - 30, pipe_range - 60)
	pipe.dead.connect(die)
	pipe.gift_col.connect(inc_score)
	add_child(pipe)
	pipes.append(pipe)


func check_top():
	if $bird.position.y < -30:
		$bird.falling = true
		stop_game()

func stop_game():
	$pipe_timer.stop()
	$bird.flying = false
	game_running = false
	death = true
	$"gui/death screen".show()

func die():
	$bird.falling = true
	stop_game()

func inc_score():
	score += 1
	$gui/score.text = str(score) + " out of 8,334,042,886!"

func _on_ground_dead() -> void:
	$bird.falling = true
	stop_game()

func _on_restart_pressed() -> void:
	get_tree().reload_current_scene()


func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
