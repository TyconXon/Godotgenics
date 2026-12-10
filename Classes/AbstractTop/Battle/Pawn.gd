@icon("res://Art/Editor/chess_pawn.svg")
class_name Pawn extends Node2D

@onready var my_board_layer : BoardLayer = get_parent();
@onready var my_board : Board = my_board_layer.my_board;

@export var board_position : Vector2i;
@export var constituent: Unit;
var graphics_node : Sprite2D;

func _ready() -> void:
	constituent.pawn = self;
	if graphics_node == null:
		graphics_node = Sprite2D.new();
		graphics_node.name = "GraphicsSprite2D"
		add_child(graphics_node);
	graphics_node.texture = constituent.graphics
	graphics_node.scale = my_board.vector_grid_pixel_size() / constituent.graphics.get_size()
	graphics_node.position += my_board.vector_grid_pixel_size() / 2
 

func legally_move_to(tile: Vector2i): ## Reasonably move the pawn following the rules
	# Check for available movement tokens
	# Check tile occupancy
	# Check range
	pass
	
func _pass_over_tile(tile: Vector2i): ## Called every time the pawn passes a tile while moving
	pass

func move(totile:Vector2i) -> bool: ## Forcefully move me
	return my_board_layer.move_pawn(self,totile);

func occupies_tile(tile:Vector2i) -> bool: #TODO: Make this work with bigger pawns
	return board_position == tile;

func set_tile_position(tile:Vector2i) -> bool:
	if my_board.tile_out_of_bounds(tile): 
		return false;
	board_position = tile;
	position = (my_board.grid_pixel_size * tile)# + ( my_board.vector_grid_pixel_size() / 2);
	
	return true
