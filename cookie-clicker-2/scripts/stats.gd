extends VBoxContainer

@onready var cookies_label: Label = $cookies
@onready var cps_label: Label = $cookiesps
@onready var cursor_price_label: Label = %cursorprice
@onready var factory_price_label: Label = %factoryprice
@onready var farmprice: Label = $"../../../rightpanel/farmupgrade/HBoxContainer/farmprice"

## cookies changing

func _on_main_cookies_changed(amount: int) -> void:
	cookies_label.text = str(amount) + " cookies"
	
	## cps changing
	
func _on_main_cps_changed(new_cps: int) -> void:
	cps_label.text = str(new_cps) + " per second"
	
	##cursor price changed
	
func _on_main_cursor_price_changed(new_price: int) -> void:
	cursor_price_label.text = str(new_price)

func _on_main_factory_price_changed(new_factory_price: int) -> void:
	factory_price_label.text = str(new_factory_price)

func _on_main_farm_price_changed(new_farm_price: int) -> void:
	farmprice.text = str(new_farm_price)
	
