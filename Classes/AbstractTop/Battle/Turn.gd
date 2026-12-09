class_name Turn extends RefCounted
var mypawn : Pawn;
#var turnid : int; ## For tracking
var turntype : int; ## For use in AI decisions
var is_bonus := false; ## Slimmer card design
var is_player_controlled := false;

var stapled_position : int = 0; ## If zero, normal. Otherwise, # of turns from the end.
var stapled_position_importance : float = 10; ## Lower = more likely to abide.

func get_character() -> Character:
	return mypawn.constituent;

func get_backing_color() -> Color: 
	# TODO: logic.
	# Color is derived from the team, so green is player side and red is evil side.
	# This is also a method so that it can be overriden, also in case there's -
	#  more teams in the future (more players)
	return Color.WHITE;

func visible_when_dead() -> bool: # TODO: logic
	return false; 
	
