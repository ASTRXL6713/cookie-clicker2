extends Control

const save_path = "user://userdata.save"

## variables (all of them)

var cookies : int = 0
var amountperclick : int = 1
var cps : int = 0
var cursor_price : int = 10
var cursor_pwr : int = 1
var factory_price : int = 100
var factory_pwr : int = 10
var farm_price : int = 1000
var farm_pwr : int = 100
var mine_price : int = 10000
var mine_pwr : int = 1000
var rocket_price : int = 100000
var rocket_pwr : int = 10000
var bank_price : int = 1000000
var bank_pwr : int = 100000
var gold_cursor_price : int = 5000
var gold_cursor_purchased : bool = false
var diamond_cursor_price : int = 20000
var diamond_cursor_purchased : bool = false
var emerald_cursor_price : int = 80000
var emerald_cursor_purchased : bool = false
var minecart_price : int = 40000
var minecart_purchased : bool = false
var mine_total_pwr : int = 0

@onready var cps_timer: Timer = $cpstimer


##signals for stat changes
@warning_ignore("unused_signal")
signal cookies_changed(click_amount: int)
@warning_ignore("unused_signal")
signal cookie_clicked(new_cps: int)
@warning_ignore("unused_signal")
signal cursor_price_changed(new_cursor_price: int)
@warning_ignore("unused_signal")
signal cps_changed(new_cps: int)
@warning_ignore("unused_signal")
signal factory_price_changed(new_factory_price: int)
@warning_ignore("unused_signal")
signal farm_price_changed(new_farm_price: int)
@warning_ignore("unused_signal")
signal mine_price_changed(new_mine_price: int)
@warning_ignore("unused_signal")
signal rocket_price_changed(new_rocket_price: int)
@warning_ignore("unused_signal")
signal bank_price_changed(new_bank_price: int)




## loading save and starting cps timer

func _ready() -> void:
	load_data()
	if gold_cursor_purchased:
		goldcursor_button.hide()
	if diamond_cursor_purchased:
		diamondcursor_button.hide()
	if emerald_cursor_purchased:
		emeraldcursor_button.hide()
	if minecart_purchased:
		minecart_button.hide()
		
	cps_timer.wait_time = 1.0
	cps_timer.timeout.connect(_on_cps_timer_timeout)
	cps_timer.start()
	_emit_all_stats()

## loading stats

func _emit_all_stats() -> void:
	cookies_changed.emit(cookies)
	cps_changed.emit(cps)
	cursor_price_changed.emit(cursor_price)
	factory_price_changed.emit(factory_price)
	farm_price_changed.emit(farm_price)
	mine_price_changed.emit(mine_price)
	rocket_price_changed.emit(rocket_price)
	bank_price_changed.emit(bank_price)
	
## saving cookies cps and upgrade prices

func save_data():
	var data = {
		"cookies": cookies,
		"amountperclick": amountperclick,
		"cps": cps,
		"cursor_price": cursor_price,
		"factory_price": factory_price,
		"farm_price": farm_price,
		"mine_price": mine_price,
		"rocket_price": rocket_price,
		"bank_price": bank_price,
		"gold_cursor_purchased": gold_cursor_purchased,
		"gold_cursor_price": gold_cursor_price,
		"diamond_cursor_purchased": diamond_cursor_purchased,
		"diamond_cursor_price": diamond_cursor_price,
		"emerald_cursor_purchased": emerald_cursor_purchased,
		"emerald_cursor_price": emerald_cursor_price,
		"minecart_purchased": minecart_purchased,
		"minecart_price": minecart_price,
	}
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_var(data)
	file.close()
	
func load_data():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path, FileAccess.READ)
		var data = file.get_var()
		file.close()
		if typeof(data) == TYPE_DICTIONARY:
			cookies = data.get("cookies", 0)
			amountperclick = data.get("amountperclick", 1)
			cps = data.get("cps", 0)
			cursor_price = data.get("cursor_price", 10)
			factory_price = data.get("factory_price", 100)
			farm_price = data.get("farm_price", 1000)
			mine_price = data.get("mine_price", 10000)
			rocket_price = data.get("rocket_price", 100000)
			bank_price = data.get("bank_price", 1000000)
			gold_cursor_price = data.get("gold_cursor_price", 5000)
			gold_cursor_purchased = data.get("gold_cursor_purchased", false)
			diamond_cursor_price = data.get("diamond_cursor_price", 20000)
			diamond_cursor_purchased = data.get("diamond_cursor_purchased", false)
			emerald_cursor_price = data.get("emerald_cursor_price", 80000)
			emerald_cursor_purchased = data.get("emerald_cursor_purchased", false)
			minecart_price = data.get("minecart_price", 40000)
			minecart_purchased = data.get("minecart_purchased", false)
	else:
		save_data()

## cookie pressing

func _on_cookie_button_down() -> void:
	cookies += amountperclick
	cookies_changed.emit(cookies)
	cookie_clicked.emit(amountperclick)
	save_data()

## buying the cursor upgrade`x

func _on_cursorupgrade_pressed() -> void:
	if cookies >= cursor_price:
		cookies -= cursor_price
		cps += cursor_pwr
		cursor_price = max(cursor_price + 1, int(cursor_price * 1.2))
		_emit_all_stats()
		save_data()

## buying factory upgarde

func _on_factoryupgrade_pressed() -> void:
	if cookies >= factory_price:
		cookies -= factory_price
		cps += factory_pwr
		factory_price = max(factory_price + 1, int(factory_price * 1.2))
		_emit_all_stats()
		save_data()

## buying farm upgrade

func _on_farmupgrade_pressed() -> void:
	if cookies >= farm_price:
		cookies -= farm_price
		cps += farm_pwr
		farm_price = max(farm_price + 1, int(farm_price * 1.2))
		_emit_all_stats()
		save_data()

##buying mine upgrade

func _on_mineupgrade_pressed() -> void:
	if cookies >= mine_price:
		cookies -= mine_price
		mine_total_pwr + mine_pwr
		cps += mine_pwr
		mine_price = max(mine_price + 1, int(mine_price * 1.2))
		_emit_all_stats()
		save_data()

## buying bank price

func _on_rocketupgrade_pressed() -> void:
	if cookies >= rocket_price:
		cookies -= rocket_price
		cps += rocket_pwr
		rocket_price = max(rocket_price + 1, int(rocket_price * 1.2))
		_emit_all_stats()
		save_data()

##buying golden cursor

@onready var goldcursor_button: Button = %goldcursor

func _on_goldcursor_pressed() -> void:
	if gold_cursor_purchased:
		return
	if cookies >= gold_cursor_price:
		cookies -= gold_cursor_price
		amountperclick *= 2
		gold_cursor_purchased = true
		goldcursor_button.hide()
		_emit_all_stats()
		save_data()

## buying diamond cursor

@onready var diamondcursor_button: Button = %diamondcursor

func _on_diamondcursor_pressed() -> void:
	if diamond_cursor_purchased:
		return
	if  cookies >= diamond_cursor_price:
		cookies-= diamond_cursor_price
		amountperclick *= 4
		diamond_cursor_purchased = true
		diamondcursor_button.hide()
		_emit_all_stats()
		save_data()

## buying emerald cursor

@onready var emeraldcursor_button: Button = %emeraldcursor


func _on_emeraldursor_pressed() -> void:
	if emerald_cursor_purchased:
		return
	if cookies >= emerald_cursor_price:
		cookies-= emerald_cursor_price
		amountperclick *= 8
		emerald_cursor_purchased = true
		emeraldcursor_button.hide()
		_emit_all_stats()
		save_data()

##buying minecart upgrade

@onready var minecart_button: Button = %minecart

func _on_minecart_pressed() -> void:
	if minecart_purchased:
		return
	if cookies >= minecart_price:
		cookies-= minecart_price
		cps -= mine_total_pwr
		mine_pwr *= 2
		cps += mine_total_pwr
		minecart_purchased = true
		minecart_button.hide()
		_emit_all_stats()
		save_data()

##cps timer

func _on_cps_timer_timeout() -> void:
	if cps > 0:
		cookies += cps
		cookies_changed.emit(cookies)
		save_data()
		


func _on_bankupgrade_pressed() -> void:
	if cookies >= bank_price:
		cookies -= bank_price
		cps += bank_pwr
		bank_price = max(bank_price + 1, int(bank_price * 1.2))
		_emit_all_stats()
		save_data()
