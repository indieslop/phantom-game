extends Node

var allCards = {"Ace of Clubs": 1, # 1 or 11
				"Two of Clubs": 2,
				"Three of Clubs": 3,
				"Four of Clubs": 4,
				"Five of Clubs": 5,
				"Six of Clubs": 6,
				"Seven of Clubs": 7,
				"Eight of Clubs": 8,
				"Nine of Clubs": 9,
				"Ten of Clubs": 10,
				"Jack of Clubs": 10,
				"Queen of Clubs": 10,
				"King of Clubs": 10,
				"Ace of Diamonds": 1, # 1 or 11
				"Two of Diamonds": 2,
				"Three of Diamonds": 3,
				"Four of Diamonds": 4,
				"Five of Diamonds": 5,
				"Six of Diamonds": 6,
				"Seven of Diamonds": 7,
				"Eight of Diamonds": 8,
				"Nine of Diamonds": 9,
				"Ten of Diamonds": 10,
				"Jack of Diamonds": 10,
				"Queen of Diamonds": 10,
				"King of Diamonds": 10,
				"Ace of Hearts": 1, # 1 or 11
				"Two of Hearts": 2,
				"Three of Hearts": 3,
				"Four of Hearts": 4,
				"Five of Hearts": 5,
				"Six of Hearts": 6,
				"Seven of Hearts": 7,
				"Eight of Hearts": 8,
				"Nine of Hearts": 9,
				"Ten of Hearts": 10,
				"Jack of Hearts": 10,
				"Queen of Hearts": 10,
				"King of Hearts": 10,
				"Ace of Spades": 1, # 1 or 11
				"Two of Spades": 2,
				"Three of Spades": 3,
				"Four of Spades": 4,
				"Five of Spades": 5,
				"Six of Spades": 6,
				"Seven of Spades": 7,
				"Eight of Spades": 8,
				"Nine of Spades": 9,
				"Ten of Spades": 10,
				"Jack of Spades": 10,
				"Queen of Spades": 10,
				"King of Spades": 10}
 

var availableCards = []

var playerCards = []
var dealerCards = []

var running = false

var playerTotal = 0
var dealerTotal = 0

var standable = true

var ended = true

var playerWins = 0
var dealerWins = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	availableCards = allCards.keys() #so like uh, availableCards is a list of all the allCards name for the values
	$"../cheats/winner".text = ""


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not running:

		if Input.is_action_just_pressed("ui_accept") and ended:
			running = true
			ended = false
			start()
		
	else:
		
		if Input.is_action_just_pressed("leftClick"): # hit (take another card)
			playerHit()
		if Input.is_action_just_pressed("rightClick") and standable: # stand (end turn)     double down can't exist if they aren't betting
			stand()
			standable = false
			
		
	$"../cheats/selfCards".text = ""
	for card in playerCards:
		$"../cheats/selfCards".text += card + ", Value = " + str(allCards[card]) + "\n" # \n sets up the new line for the next card
			
	$"../cheats/dealerCards".text = ""
	for card in dealerCards:
		$"../cheats/dealerCards".text += card + ", Value = " + str(allCards[card]) + "\n" # \n sets up the new line for the next card
	
	$"../cheats/wins".text = "wins:" + "\nplayer wins = " + str(playerWins) + "\ndealer wins = " + str(dealerWins) + "\ndifference = " + str(dealerWins - playerWins)
	
	
func start():
	allCards["Ace of Clubs"] = 1
	allCards["Ace of Diamonds"] = 1
	allCards["Ace of Hearts"] = 1
	allCards["Ace of Spades"] = 1
	
	standable = true
	availableCards = allCards.keys() # reset the deck
	$"../cheats/winner".text = ""
	
	playerCards = []
	dealerCards = []
	playerTotal = 0
	dealerTotal = 0
	
	playerHit()
	playerHit()
	
	dealerHit()

func playerHit():
	var card = getCard()
	if card in ["Ace of Clubs", "Ace of Diamonds", "Ace of Hearts", "Ace of Spades"]:
		pass
	playerCards.append(card)
	
	playerTotal += allCards[card]
	$"../cheats/selfTotal".text = "self total = " + str(playerTotal)
	
	if playerTotal > 21:
		running = false
		finish()

func dealerHit():
	var card = getCard()
	dealerCards.append(card)
	
	dealerTotal += allCards[card]
	$"../cheats/dealerTotal".text = "dealer total = " + str(dealerTotal)
	
func stand():
	running = false
	while dealerTotal < 17:
		dealerHit()
		await get_tree().create_timer(randf_range(0.5, 0.65)).timeout
	finish()

func finish():
	if playerTotal > 21 and dealerTotal > 21:
		$"../cheats/winner".text = "winner = dealer"
		dealerWins += 1
	elif playerTotal == 21 and dealerTotal == 21:
		$"../cheats/winner".text = "winner = draw"
	elif playerTotal > 21 and dealerTotal <= 21:
		$"../cheats/winner".text = "winner = dealer"
		dealerWins += 1
	elif playerTotal <= 21 and dealerTotal > 21:
		$"../cheats/winner".text = "winner = player"
		playerWins += 1
	elif playerTotal <= 21 and dealerTotal <= 21:
		if playerTotal > dealerTotal:
			$"../cheats/winner".text = "winner = player"
			playerWins += 1
		elif dealerTotal > playerTotal:
			$"../cheats/winner".text = "winner = dealer"
			dealerWins += 1
		else:
			$"../cheats/winner".text = "winner = draw"
	ended = true
	
func getCard():
	var card = availableCards[randi_range(0, len(availableCards) - 1)]
	availableCards.erase(card)
	return card
