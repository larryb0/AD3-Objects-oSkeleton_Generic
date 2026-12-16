
image_speed = RATE.STOP;

requestor_id = 0;
vsp = -1;
hsp = 0;
alarm_live = false;
target = oRed_Onions;
shopping_list = create_shopping_list_NPC();
current_item = 0;
previous_state = 0;

alarm_variable = {
	take_item : 0,
	seconds : 1
}

state_idle = function() {

}

state_leave = function () {
	moveto_y(oColl_Shop_Exit,leave_shop);
	x += hsp;
	y += vsp;
}

state_checkout = function () {
	moveto_y(oShopkeep,stop_and_checkout);
	x += hsp;
	y += vsp;
}

state_delay = function () {
	if (alarm_live = false) {
		alarm[alarm_variable.take_item] = game_get_speed(gamespeed_fps) * alarm_variable.seconds;
		alarm_live = true;
	}
}

state_shop = function () {
	moveto_y(shopping_list[current_item],stop_and_take,true);
	x += hsp;
	y += vsp;
}

state = state_shop;