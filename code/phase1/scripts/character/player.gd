# Player.gd
# Player character controller
# Handles: movement, interaction, stats display

extends CharacterBody2D

# Movement settings
const MOVE_SPEED: float = 200.0  # pixels per second
const TILE_SIZE: int = 32        # standard tile size

# Animation
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var interaction_area: Area2D = $InteractionArea

# State
var is_moving: bool = false
var facing_direction: Vector2 = Vector2.DOWN
var can_interact: bool = true

# Tool state
var current_tool: String = ""
var is_using_tool: bool = false

func _ready():
	print("Player initialized")
	add_to_group("player")

func _physics_process(delta):
	_handle_movement(delta)

func _unhandled_input(event: InputEvent):
	if event is InputEventKey:
		if event.pressed:
			_handle_tool_input(event)

func _handle_movement(delta):
	var input_direction = Vector2(
		Input.get_axis("move_left", "move_right"),
		Input.get_axis("move_up", "move_down")
	)
	
	if input_direction != Vector2.ZERO:
		facing_direction = input_direction.normalized()
		velocity = facing_direction * MOVE_SPEED
		is_moving = true
		
		# Update animation
		_update_animation()
	else:
		velocity = Vector2.ZERO
		is_moving = false
		_stop_animation()
	
	move_and_slide()

func _update_animation():
	var direction = facing_direction
	
	if direction.x < 0:
		animated_sprite.play("walk_left")
	elif direction.x > 0:
		animated_sprite.play("walk_right")
	elif direction.y < 0:
		animated_sprite.play("walk_up")
	else:
		animated_sprite.play("walk_down")

func _stop_animation():
	animated_sprite.stop()
	# Set idle frame based on last direction
	var direction = facing_direction
	if direction.x < 0:
		animated_sprite.play("idle_left")
	elif direction.x > 0:
		animated_sprite.play("idle_right")
	elif direction.y < 0:
		animated_sprite.play("idle_up")
	else:
		animated_sprite.play("idle_down")

func _handle_tool_input(event: InputEventKey):
	match event.keycode:
		KEY_1:
			_use_tool("hoe")
		KEY_2:
			_use_tool("watering_can")
		KEY_3:
			_use_tool("sickle")
		KEY_SPACE:
			_interact()

func _use_tool(tool_name: String):
	if is_using_tool:
		return
	
	current_tool = tool_name
	is_using_tool = true
	can_interact = false
	
	# Play tool animation
	var anim_name = tool_name + "_" + _get_direction_name()
	animated_sprite.play(anim_name)
	
	# TODO: Trigger tool effect based on type
	# Tool usage is handled in farming system
	
	# Reset after animation
	await get_tree().create_timer(0.5).timeout
	is_using_tool = false
	can_interact = true

func _get_direction_name() -> String:
	if facing_direction.x < 0:
		return "left"
	elif facing_direction.x > 0:
		return "right"
	elif facing_direction.y < 0:
		return "up"
	else:
		return "down"

func _interact():
	if not can_interact:
		return
	
	# Check for interactable objects in range
	var bodies = interaction_area.get_overlapping_bodies()
	for body in bodies:
		if body.has_method("interact"):
			body.interact(self)
			break

# Tool state queries
func has_tool() -> bool:
	return current_tool != ""

func get_current_tool() -> String:
	return current_tool

func is_tool_ready() -> bool:
	return can_interact and not is_using_tool