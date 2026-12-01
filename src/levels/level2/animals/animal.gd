extends Node2D

const TILE_SIZE: float = BaseLevel.TILE_SIZE
const TURNS_TO_MOVE: int = 2

@export var player_node: CharacterBody2D = null
@export var tilemap_layer_node: TileMapLayer = null
@export var target: Marker2D = null
@export var visual_path_line2D: Line2D = null

var characterInRange: bool = false
var pathfinding_grid: AStarGrid2D = AStarGrid2D.new()
var path_to_target: Array = []
var turn_counter: int = 1
var interactable: bool = true


func _ready() -> void:
	visual_path_line2D.global_position = Vector2(TILE_SIZE/2.0, TILE_SIZE/2.0)
	
	pathfinding_grid.region = tilemap_layer_node.get_used_rect()
	pathfinding_grid.cell_size = Vector2(TILE_SIZE, TILE_SIZE)
	pathfinding_grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_NEVER
	pathfinding_grid.update()
	
	for cell in tilemap_layer_node.get_used_cells():
		pathfinding_grid.set_point_solid(cell, true)


func _process(_delta: float) -> void:
	if characterInRange and Input.is_action_just_pressed("interact"):
		_move_ai()


func _move_ai() -> void:
	if global_position.is_equal_approx(target.global_position):
		interactable = false
		GlobalInventory.animals +=1
		_on_area_2d_body_exited(player_node)
		return
	
	path_to_target = pathfinding_grid.get_point_path(global_position / TILE_SIZE, target.global_position / TILE_SIZE)
	visual_path_line2D.points = path_to_target
	
	if turn_counter != TURNS_TO_MOVE:
		turn_counter += 1
	else:
		if path_to_target.size() > 1:
			path_to_target.remove_at(0)
			var go_to_pos: Vector2 = path_to_target[0] + Vector2(TILE_SIZE/2.0, TILE_SIZE/2.0)
			
			if go_to_pos.x != global_position.x:
				$Sprite2D.flip_h = go_to_pos.x < global_position.x
			
			var tween: Tween = create_tween()
			tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
			tween.tween_property(self, "global_position", go_to_pos, 0.33)
			
			visual_path_line2D.points = path_to_target
			
			turn_counter = 1
			
			await tween.finished
				


func _on_area_2d_body_entered(body:Node2D) -> void:
	if interactable and body.is_in_group("character"):
		characterInRange = true
		body.pickupLayer.visible = true

func _on_area_2d_body_exited(body:Node2D) -> void:
	if body.is_in_group("character"):
		characterInRange = false
		body.pickupLayer.visible = false
