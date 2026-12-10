class_name BattleMananger
extends Node


@export var starting_round : int = 1;
@export_enum("Enemies", "Player", "None") var ambushing := "None";

var _current_turn_index : int = -1;
var current_turn : Turn;
var _current_round_index : int = 1;

#@export var run_aways := 0;
@export var board : Board;
var timeline : Array[Turn]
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
	
func _input(event: InputEvent) -> void:
	if event.is_action_released("Select"):
		var curpawn := current_turn.mypawn;
		var wannatile : Vector2i = board.get_mouse_to_grid();
		print(curpawn.move(wannatile));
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
	timeline = [];
	for pawn:Pawn in all_characters:
		var thisturn = Turn.new();
		thisturn.mypawn = pawn;
		thisturn.is_bonus = false;
		thisturn.is_player_controlled = pawn.constituent.faction == Enums.Factions.allies;
		timeline.append(thisturn);
		
	_timeline_redisplay()
	
func _timeline_redisplay():
	for a in timeline_h_box.get_children():
		a.queue_free()
	for pwn: Turn in timeline:
		var new_card : TextureButton = TextureButton.new();
		new_card.texture_normal = pwn.get_character().graphics;
		new_card.stretch_mode = TextureButton.STRETCH_SCALE;
		new_card.custom_maximum_size = Vector2(50,50);
		new_card.tooltip_text = pwn.get_character().name + "\n" + pwn.get_character().description
		timeline_h_box.add_child(new_card)

func _timeline_initiate():
	print("Initiating battle timeline...");
	_current_turn_index = 0;
	_timeline_start_turn();
	

func _timeline_start_turn():
	current_turn = timeline[_current_turn_index];
	var current_chara : Character = current_turn.get_character();
	
	print("> Starting " + current_chara.name + "'s turn.")
	
	# Display current information.
	$UserInterface/Timeline/CurrentCharacterPanel/MarginContainer/CurrentCharacterLabel.text = current_chara.name;
	
	# Indicate which turn card is current.
	for card: TextureButton in timeline_h_box.get_children():
		card.modulate = Color.DARK_GRAY;
		card.offset_top = 0;
	timeline_h_box.get_children()[_current_turn_index].modulate = Color.WHITE;
	timeline_h_box.get_children()[_current_turn_index].offset_top = 5;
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
