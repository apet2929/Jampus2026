extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.gift_collected.connect(play_santa)
	Globals.gift_failed.connect(play_santa)

func play_elf():
	$ElfReporter.on_trigger()

func play_santa():
	$Santa.on_trigger()

func play_krampus():
	$Krampus.on_trigger()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
