class_name BattleMananger
extends Node


@export var starting_round : int = 1;
@export_enum("Enemies", "Player", "None") var ambushing := "None";

var _current_turn_index : int = -1;
var _current_round_index : int = 1;

#@export var run_aways := 0;
@export var board : Board;
@export var timeline : Array[Pawn]
@export_group("Nodes")
@export var timeline_h_box: HBoxContainer

signal perform_trigger(which : Enums.Trigger, context : EffectCallable.EffectContext)


#region Engine Entrypoints
# --- 
# --- Engine Entrypoints
# ---

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_timeline_setup();
	_timeline_initiate();
	$UserInterface/CharacterControls/EndTurnButton.connect("pressed",_timeline_end_turn);
	print(timeline);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
#endregion
#region Proceedures
# ---
# --- Proceedures
# ---


## Set-up the timeline at the start of every round, using initiative and <extra turns>.
func _timeline_setup():
	print("Setting up the timeline...")
	var all_characters : Array[Pawn] = all_pawns_from_layer(Enums.Layers.characters)
	all_characters.sort_custom(func(a:Pawn,b:Pawn):return a.constituent.get_initiative() > b.constituent.get_initiative())
	timeline = all_characters
	_timeline_redisplay()
	
func _timeline_redisplay():
	for a in timeline_h_box.get_children():
		a.queue_free()
	for pwn: Pawn in timeline:
		var new_card : TextureButton = TextureButton.new();
		new_card.texture_normal = pwn.constituent.graphics
		new_card.stretch_mode = TextureButton.STRETCH_SCALE
		new_card.custom_maximum_size = Vector2(50,50)
		timeline_h_box.add_child(new_card)

func _timeline_initiate():
	print("Initiating battle timeline...");
	_current_turn_index = 0;
	_timeline_start_turn();
	

func _timeline_start_turn():
	var current_pawn : Pawn = timeline[_current_turn_index];
	var current_chara : Character = current_pawn.constituent;
	
	print("> Starting " + current_chara.name + "'s turn.")
	
	# Display current information.
	$UserInterface/Timeline/CurrentCharacterPanel/MarginContainer/CurrentCharacterLabel.text = current_chara.name;
	
	# Indicate which turn card is current.
	for card in timeline_h_box.get_children():
		card.modulate = Color.WHITE;
	timeline_h_box.get_children()[_current_turn_index].modulate = Color.RED;

func _timeline_end_turn():
	print("> Ending turn;")
	if _current_turn_index + 1 < timeline.size():
		_current_turn_index += 1;
		_timeline_start_turn();
	else:
		_timeline_end_round();
	
func _timeline_end_round():
	print("> Ending round;")
	_current_round_index += 1;
	_timeline_start_round();

func _timeline_start_round():
	print("> Starting round " + str(_current_round_index) + ".");
	_current_turn_index = 0;
	_timeline_start_turn();

#endregion
#region Helper Methods
# ---
# --- Helper Methods
# ---

func all_pawns() -> Array[Unit]:
	var culmination: Array = [];
	for layer:BoardLayer in board.layers.values():
		culmination.append_array(layer.data)
	return culmination;
	
func all_pawns_from_layer(layer: Enums.Layers) -> Array[Pawn]:
	return board.layers[layer].data;
#endregion
