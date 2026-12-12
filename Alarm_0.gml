if (previous_state = "SHOPPING") {
	if (shopping_list[current_item].image_index < 54) {
		shopping_list[current_item].image_index++;
		current_item++;
		alarm_live = false;
		//state_switch(state_shop);
		if (current_item = array_length(shopping_list)) {
			state_switch(state_checkout);
		}
		else {
			state_switch(state_shop);
		}
		previous_state = 0;
	}
	else {
		state_switch(state_idle); //To be completed, this space in the event the item is out of stock	
	}
}
if (previous_state = "CHECKOUT") {
	alarm_live = false;
	oShopkeep.money += array_length(shopping_list);
	previous_state = 0;
	//show_debug_message(string(oShopkeep.money));
	state_switch(state_leave);
}