extends CanvasLayer

@onready var score: Label = $Score
@onready var combo: Label = $MaxCombo
@onready var rank: Label = $Rank

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	SignalBus.gameover.connect(_showt)

func _showt() -> void:
	visible = true
	
	score.text = "Score: " + str(SignalBus.final_score)
	combo.text = "Max Combo: " + str(SignalBus.max_combo)
	rank.text = str(SignalBus.rank)
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
