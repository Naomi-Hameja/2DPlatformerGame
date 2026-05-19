extends CanvasLayer

var coins = 0

# function converts coin to string for display
func _ready() -> void:
	$CoinCount.text = str(coins)

# signal for coins collected
func _on_coin_collected() -> void:
	coins = coins + 1
	_ready()
