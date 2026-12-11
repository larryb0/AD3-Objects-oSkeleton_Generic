shopping_list[current_item].image_index++;
current_item++;
alarm_live = false;
//state_switch(state_shop);
if (current_item = array_length(shopping_list)) {
	state_switch(state_idle);
}
else {
	state_switch(state_shop);
}