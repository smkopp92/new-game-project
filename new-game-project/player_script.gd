extends Node2D

# --- Configuration Variables ---
# Set the speed at which player moves
var move_speed: float = 150.0

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # This function is not needed in this simple script

# Called every frame. 'delta' is the elapsed time since the previous frame.
# We use _process() because we want smooth movement relative to delta time
func _process(delta: float):
	var velocity: Vector2 = Vector2.ZERO
	
	# Check if user pressed key and adjust velocity accordingly
	if Input.is_action_pressed("ui_right"):
		velocity.x += 1
	if Input.is_action_pressed("ui_left"):
		velocity.x -= 1
	
	# Move the player using move_and_slide which handles collision automatically
	# Returns true if moving successfully, false if collision occurred
	move_and_slide(velocity * move_speed)