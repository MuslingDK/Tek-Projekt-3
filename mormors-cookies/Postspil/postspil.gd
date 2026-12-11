extends Node2D

@export var sentences : Array[String] ## Seperates pieces with %
var correctOrder = []
var stripPre = preload("res://Postspil/sentence_strip.tscn")

func _ready() -> void:
	newEnvelope()

func _process(delta: float) -> void:
	var currentSentence : PackedStringArray
	for i in $CanvasLayer/PopUp/Label/Strips.get_children():
		if i is Label:
			currentSentence.append(i.text.erase(i.text.length()-1, 1))
	
	if currentSentence == correctOrder:
		print("Thyne victory hast been assured")


func newEnvelope():
	var sentence = sentences.pick_random()
	correctOrder = splitString(sentence)
	print(correctOrder)
	
	$CanvasLayer/PopUp/Label.text = sentence
	
	for i in correctOrder:
		instStrip(i)
	for i in $CanvasLayer/PopUp/StripContainer.get_children():
		$CanvasLayer/PopUp/StripContainer.move_child(i, randi_range(0, $CanvasLayer/PopUp/StripContainer.get_children().size()-1))

func instStrip(text : String):
	var strip = stripPre.instantiate()
	strip.text = text
	$CanvasLayer/PopUp/StripContainer.add_child(strip)

func splitString(str : String) -> PackedStringArray:
	return str.split("%")
