extends CharacterBody2D
class_name BaseCharacter

@export_category("Variables")
@export var move_speed: float = 0.33
@export var can_move: bool = true

@onready var _animation: AnimationPlayer = $Animation
@onready var _sprite2D: Sprite2D = $Sprite
@onready var _ray: RayCast2D = $RayCast
@onready var pickupLayer: CanvasLayer = $pickupLayer

var _anim_dir: StringName
var direction: Vector2
var moving: bool

#signal player_did_a_move


func _ready() -> void:
	GlobalInventory.set_character_reference(self)


func _physics_process(_delta) -> void:
	_move()
	_animate()


func _move() -> void:
	if moving:
		return
		
	direction = Vector2.ZERO
	
	if not can_move:
		return
		
		
	direction = Vector2(
		Input.get_axis("move_left", "move_right"),
		Input.get_axis("move_up", "move_down")
	)
	
	if direction.x and direction.y:
		direction.y = 0
		
	if direction and not moving:
		_ray.target_position = direction * BaseLevel.TILE_SIZE
		_ray.force_raycast_update()
		
		if not _ray.is_colliding(): 
			moving = true
			var tween = create_tween()
			tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
			tween.tween_property(self, "position", position + direction * BaseLevel.TILE_SIZE, move_speed)
			tween.tween_callback(_not_moving)
			
			#emit_signal("player_did_a_move")


func _not_moving() -> void:
	moving = false


func _animate() -> void:
	if direction:
		match direction:
			Vector2.DOWN:
				_animation.play("walk_down")
				_anim_dir = "down"
			Vector2.UP:
				_animation.play("walk_up")
				_anim_dir = "up"
			Vector2.LEFT, Vector2.RIGHT:
				_animation.play("walk_side")
				match direction:
					Vector2.LEFT:
						_sprite2D.flip_h = false
					Vector2.RIGHT:
						_sprite2D.flip_h = true
				_anim_dir = "side"
	else:
		match _anim_dir:
			"down": _animation.play("idle_down")
			"up": _animation.play("idle_up")
			"side": _animation.play("idle_side")
