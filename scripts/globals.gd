extends Node

signal gift_picked_up(gift)
signal gift_collected(gift)
signal gift_failed(gift)
signal game_over
signal reset_camera
signal tutorial_done

var score = 0
var gifts = []
