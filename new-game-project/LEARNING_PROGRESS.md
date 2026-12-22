# Godot Learning Project - Learning Journal

## Project Overview

**What We're Building:**
A simple 2D side-scrolling game that you will create step-by-step, learning one concept at a time. This will serve as your first practical project in Godot.

**The Goal:**
To build from scratch a functional side-scroller with:
- A controllable player character (movement + jumping)
- Basic platforms and gravity
- A camera that follows the player horizontally
- Collectible items
- Simple level design and collision detection

**Purpose of This Project:**
This is NOT just about making a game - it's about **understanding how games are built** in Godot. We'll focus on learning GDScript, node systems, physics, signals, and the Godot engine architecture. Speed matters less than understanding!

---

## Technical Details

| Property | Value |
|----------|-------|
| **Godot Version** | 4.8 |
| **Language** | GDScript (Godot's native scripting language) |
| **Rendering** | Canvas-based (ideal for 2D games) |
| **Graphics API** | D3D12 (Windows) |

## Features Implemented

- [x] **Milestone 1:** Player can move left/right with keyboard ⭐ COMPLETE
- [ ] **Milestone 2:** Player jumping and gravity
- [ ] **Milestone 3:** Platform collision detection
- [ ] **Milestone 4:** Camera follows player horizontally
- [ ] **Milestone 5:** Collectibles pickup system

---

### What We're About to Build

**Milestone 1:** A basic player object that responds to keyboard input

**Learning Objectives:**
- Understand how scenes work in Godot
- Create and use GDScript files from the Editor
- Work with Node properties (position, size, color)
- Read input events using `Input.is_pressed()`
- Update node properties inside functions
- Understand when the project closes (Enter/ESC key)

### What We'll Learn Today:

#### 1. **The Player Node**
We'll create a simple Node2D with:
- A visible rectangle sprite (to see movement)
- A CollisionShape2D for physics detection
- Movement input handling via keyboard events

#### 2. **Left/Right Movement**
You will learn:
- `Input.is_pressed(Input.MOUSE_LEFT_BUTTON)` and similar APIs
- Using vectors (`Vector2`) for movement direction
- `move_and_slide()` - the holy grail of Godot movement!

#### 3. **The Scene Tree**
- How nodes relate to parent/child in hierarchy
- Accessing children with `get_child()`
- Adding nodes dynamically in GDScript (optional later)

### Testing Instructions

When we're ready:
1. Create a new Node2D in the Godot Editor scene tree
2. Double-click on it in the Inspector → enter "Player" as the name
3. Set size to 40x40 pixels, make it red for visibility
4. Open GDScript editor from the bottom panel → paste our player script
5. Play the game (press Enter or hit F5)
6. Press Left/Right arrow keys and watch the player move!

### Important Concept: `move_and_slide()`

This function is crucial to understand:
- It handles collision automatically during movement
- It only moves horizontally for now in Milestone 1
- Returns `true` if successfully moving, `false` otherwise (no collision)
- Called once per frame via `_process(delta)`
