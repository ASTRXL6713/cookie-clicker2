
extends Control

const save_path = "user://userdata.save"
const PRICE_MULTIPLIER := 1.2

## Stats

var cookies: int = 0
var amountperclick: int = 1
var cps: int = 0

## Buildings

var buildings := {
	"cursor": {
		"price": 10,
		"power": 1,
		"owned": 0
	},
	"factory": {
		"price": 100,
		"power": 10,
		"owned": 0
	},
	"farm": {
		"price": 1000,
		"power": 100,
		"owned": 0
	},
	"mine": {
		"price": 10000,
		"power": 1000,
		"owned": 0
	},
	"rocket": {
		"price": 100000,
		"power": 10000,
		"owned": 0
	},
	"bank": {
		"price": 1000000,
		"power": 100000,
		"owned": 0
	},
	"temple": {
		"price": 10000000,
		"power": 1000000,
		"owned": 0
	}
}

## Special upgrades

var special_upgrades := {
	"gold_cursor": {
		"price": 5000,
		"purchased": false,
		"click_multiplier": 2
	},
	"diamond_cursor": {
		"price": 20000,
		"purchased": false,
		"click_multiplier": 4
	},
	"emerald_cursor": {
		"price": 80000,
		"purchased": false,
		"click_multiplier": 8
	},
	"obsidian_cursor": {
		"price": 120000,
		"purchased": false,
		"click_multiplier": 32
	},
	"minecart": {
		"price": 40000,
		"purchased": false,
		"building": "mine",
		"multiplier": 2
	},
	"fertilizer": {
		"price": 60000,
		"purchased": false,
		"building": "farm",
		"multiplier": 2
	},
	"betterfuel": {
		"price": 80000,
		"purchased": false,
		"building": "rocket",
		"multiplier": 2
	},
	"stock": {
		"price": 100000,
		"purchased": false,
		"building": "bank",
		"multiplier": 2
	},
}

## Signals

signal cookies_changed(new_cookies: int)
signal cookie_clicked(click_amount: int)
signal cps_changed(new_cps: int)
signal click_power_changed(new_power: int)

signal cursor_price_changed(new_price: int)
signal factory_price_changed(new_factory_price: int)
signal farm_price_changed(new_farm_price: int)
signal mine_price_changed(new_mine_price: int)
signal rocket_price_changed(new_rocket_price: int)
signal bank_price_changed(new_bank_price: int)
signal temple_price_changed(new_temple_price: int)

## onready variables

@onready var cps_timer: Timer = $cpstimer

@onready var goldcursor_button: Button = %goldcursor
@onready var diamondcursor_button: Button = %diamondcursor
@onready var emeraldcursor_button: Button = %emeraldcursor
@onready var obsidiancursor_button: Button = %obsidiancursor
@onready var minecart_button: Button = %minecart
@onready var fertilizer_button: Button = %fertilizer
@onready var betterfuel_button: Button = %betterfuel
@onready var stocks_button: Button = %stocks



## ready

func _ready() -> void:
	load_data()
	update_special_upgrade_buttons()

	cps_timer.wait_time = 1.0

	if not cps_timer.timeout.is_connected(_on_cps_timer_timeout):
		cps_timer.timeout.connect(_on_cps_timer_timeout)

	cps_timer.start()
	_emit_all_stats()


## buying buildings

func buy_building(id: String) -> void:
	if not buildings.has(id):
		push_warning("Unknown building: " + id)
		return

	var building: Dictionary = buildings[id]
	var price: int = building["price"]

	if cookies < price:
		return

	cookies -= price
	building["owned"] += 1
	cps += building["power"]

	building["price"] = max(
		price + 1,
		int(price * PRICE_MULTIPLIER)
	)

	buildings[id] = building

	_emit_all_stats()
	save_data()


## buying buildings

func _on_cursorupgrade_pressed() -> void:
	buy_building("cursor")

func _on_factoryupgrade_pressed() -> void:
	buy_building("factory")

func _on_farmupgrade_pressed() -> void:
	buy_building("farm")

func _on_mineupgrade_pressed() -> void:
	buy_building("mine")

func _on_rocketupgrade_pressed() -> void:
	buy_building("rocket")

func _on_bankupgrade_pressed() -> void:
	buy_building("bank")

func _on_templeupgrade_pressed() -> void:
	buy_building("temple")


## Buying special upgrades

func buy_special_upgrade(id: String) -> void:
	if not special_upgrades.has(id):
		push_warning("Unknown special upgrade: " + id)
		return

	var upgrade: Dictionary = special_upgrades[id]

	if upgrade["purchased"]:
		return

	if cookies < upgrade["price"]:
		return

	# Validate building before charging the player.
	if upgrade.has("building"):
		if not buildings.has(upgrade["building"]):
			push_warning("Unknown building: " + upgrade["building"])
			return

	cookies -= upgrade["price"]
	upgrade["purchased"] = true

	## click multi
	if upgrade.has("click_multiplier"):
		amountperclick *= upgrade["click_multiplier"]

	## Building multi
	if upgrade.has("building"):
		multiply_building_power(
			upgrade["building"],
			upgrade["multiplier"]
		)

	special_upgrades[id] = upgrade

	update_special_upgrade_buttons()
	_emit_all_stats()
	save_data()


## building multiplier logic

func multiply_building_power(building_id: String, multiplier: int) -> void:
	if not buildings.has(building_id):
		push_warning("Unknown building: " + building_id)
		return

	if multiplier < 1:
		push_warning("Building multiplier must be at least 1.")
		return

	var building: Dictionary = buildings[building_id]

	var old_power: int = building["power"] * building["owned"]

	building["power"] *= multiplier

	var new_power: int = building["power"] * building["owned"]

	cps += new_power - old_power

	buildings[building_id] = building


## buying special upgrades

func _on_goldcursor_pressed() -> void:
	buy_special_upgrade("gold_cursor")

func _on_diamondcursor_pressed() -> void:
	buy_special_upgrade("diamond_cursor")

func _on_emeraldcursor_pressed() -> void:
	buy_special_upgrade("emerald_cursor")

func _on_obsidiancursor_pressed() -> void:
	buy_special_upgrade("obsidian_cursor")
	
func _on_minecart_pressed() -> void:
	buy_special_upgrade("minecart")

func _on_fertilizer_pressed() -> void:
	buy_special_upgrade("fertilizer")

func _on_betterfuel_pressed() -> void:
	buy_special_upgrade("betterfuel")

func _on_stocks_pressed() -> void:
	buy_special_upgrade("stock")

## Hide purchased upgrades

func update_special_upgrade_buttons() -> void:
	goldcursor_button.visible = not special_upgrades["gold_cursor"]["purchased"]
	diamondcursor_button.visible = not special_upgrades["diamond_cursor"]["purchased"]
	emeraldcursor_button.visible = not special_upgrades["emerald_cursor"]["purchased"]
	obsidiancursor_button.visible = not special_upgrades["obsidian_cursor"]["purchased"]
	minecart_button.visible = not special_upgrades["minecart"]["purchased"]
	fertilizer_button.visible = not special_upgrades["fertilizer"]["purchased"]
	betterfuel_button.visible = not special_upgrades["betterfuel"]["purchased"]
	stocks_button.visible = not special_upgrades["stock"]["purchased"]


## Clicking the cookie

func _on_cookie_button_down() -> void:
	cookies += amountperclick

	cookies_changed.emit(cookies)
	cookie_clicked.emit(amountperclick)

	save_data()


## CPS timer

func _on_cps_timer_timeout() -> void:
	if cps <= 0:
		return

	cookies += cps

	cookies_changed.emit(cookies)
	save_data()


## Update all stats

func _emit_all_stats() -> void:
	cookies_changed.emit(cookies)
	cps_changed.emit(cps)
	click_power_changed.emit(amountperclick)

	cursor_price_changed.emit(buildings["cursor"]["price"])
	factory_price_changed.emit(buildings["factory"]["price"])
	farm_price_changed.emit(buildings["farm"]["price"])
	mine_price_changed.emit(buildings["mine"]["price"])
	rocket_price_changed.emit(buildings["rocket"]["price"])
	bank_price_changed.emit(buildings["bank"]["price"])
	temple_price_changed.emit(buildings["temple"]["price"])


## Saving

func save_data() -> void:
	var data := {
		"cookies": cookies,
		"amountperclick": amountperclick,
		"cps": cps,
		"buildings": buildings,
		"special_upgrades": special_upgrades
	}

	var file := FileAccess.open(save_path, FileAccess.WRITE)

	if file == null:
		push_error("Could not open save file for writing.")
		return

	file.store_var(data)
	file.close()


## Loading

func load_data() -> void:
	if not FileAccess.file_exists(save_path):
		save_data()
		return

	var file := FileAccess.open(save_path, FileAccess.READ)

	if file == null:
		push_error("Could not open save file.")
		return

	var data = file.get_var()
	file.close()

	if typeof(data) != TYPE_DICTIONARY:
		push_warning("Invalid save.")
		return

	cookies = data.get("cookies", 0)
	amountperclick = data.get("amountperclick", 1)
	cps = data.get("cps", 0)

	# Load buildings
	if data.get("buildings") is Dictionary:
		for id in buildings:
			if data["buildings"].has(id):
				for key in buildings[id]:
					if data["buildings"][id].has(key):
						buildings[id][key] = data["buildings"][id][key]

	# Load special upgrades
	if data.get("special_upgrades") is Dictionary:
		for id in special_upgrades:
			if data["special_upgrades"].has(id):
				for key in special_upgrades[id]:
					if data["special_upgrades"][id].has(key):
						special_upgrades[id][key] = data["special_upgrades"][id][key]
