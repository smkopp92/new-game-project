extends Node2D

# --- Configuration Variables ---
# Set the speed at which player moves
var move_speed: float = 150.0

# Add CollisionShape2D for physics support
func _ready():
	# Create and add a CollisionShape2D with Rectangle shape for physics
	var collision = CollisionShape2D.new()
	collision.shape = RectangleShape2D.new()
	collision.shape.size = Vector2(40, 40)
	add_child(collision)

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