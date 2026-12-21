extends VBoxContainer

@onready var cookies_label: Label = $cookies
@onready var cps_label: Label = $cookiesps
@onready var cursor_price_label: Label = %cursorprice
@onready var factory_price_label: Label = %factoryprice
@onready var farmprice: Label = %farmprice
@onready var mineprice: Label = %mineprice
@onready var rocketprice: Label = %rocketprice
@onready var bankprice: Label = %bankprice






## putting , in numbers for better visual

func format_number(number: int) -> String:
	var formatted = str(number)
	var result = "" 
	var count = 0
	
	for i in range(formatted.length() -1, -1, -1):
		result = formatted[i] + result
		count += 1
		
		if count % 3 == 0 and i > 0:
			result = "," + result
		
	return result

## cookies changing

func _on_main_cookies_changed(amount: int) -> void:
	cookies_label.text = format_number(amount) + " cookies"
	
## cps changing
	
func _on_main_cps_changed(new_cps: int) -> void:
	cps_label.text = format_number(new_cps) + " per second"
	
##cursor price changed
	
func _on_main_cursor_price_changed(new_price: int) -> void:
	cursor_price_label.text = format_number(new_price)

##factory price changed

func _on_main_factory_price_changed(new_factory_price: int) -> void:
	factory_price_label.text = format_number(new_factory_price)

##farm price changed

func _on_main_farm_price_changed(new_farm_price: int) -> void:
	farmprice.text = format_number(new_farm_price)

##mine price changed

func _on_main_mine_price_changed(new_mine_price: int) -> void:
	mineprice.text = format_number(new_mine_price)
	
## rocket price changed

func _on_main_rocket_price_changed(new_rocket_price: int) -> void:
	rocketprice.text = format_number(new_rocket_price)
	
## bank price changed

func _on_main_bank_price_changed(new_bank_price: int) -> void:
	bankprice.text = format_number(new_bank_price)
