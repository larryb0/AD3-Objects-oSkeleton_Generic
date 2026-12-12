
image_speed = RATE.STOP;

requestor_id = 0;
vsp = -1;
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
	//show_debug_message(string("My ID is ") + string(id) + string(" and I am IDLE"));
	//show_debug_message(string(array_length(shopping_list)));
}

state_leave = function () {
	//show_debug_message(string("My ID is ") + string(id) + string(" and I am LEAVING"));	
	move_to(oColl_Shop_Exit,leave_shop);
	x += hsp;
	y += vsp;
}

state_checkout = function () {
	//show_debug_message(string("My ID is ") + string(id) + string(" and I am CHECKING OUT"));
	//show_debug_message(string("My ID is ") + string(id) + string(" and my Y is " + string(y)));
	//show_debug_message(string("Shopkeer's ID is ") + string(oShopkeep.id) + string(" and my Y is " + string(oShopkeep.y)));

	move_to(oShopkeep,stop_and_checkout);

	//switch (sign(oShopkeep.y - y)) {
	//	case 1 :
	//		vsp = RATE.DEFAULT;
	//	break;
		
	//	case -1 :
	//		vsp = -RATE.DEFAULT;
	//	break;
		
	//	case 0 :
	//		vsp = RATE.STOP;
	//		if (place_meeting(x + hsp, y, oShopkeep)) {
	//			hsp = RATE.STOP;
	//			previous_state = "CHECKOUT";
	//			state_switch(state_idle);
	//		}
	//		else {
	//			hsp = -RATE.DEFAULT;
	//		}
	//	break;
	//}
	x += hsp;
	y += vsp;
}

state_delay = function () {
	//show_debug_message(string("My ID is ") + string(id) + string(" and I am DELAY"));
	if (alarm_live = false) {
		alarm[alarm_variable.take_item] = game_get_speed(gamespeed_fps) * alarm_variable.seconds;
		alarm_live = true;
	}
}

state_shop = function () {
	//show_debug_message(string("My ID is " + string(id) + string(" and my shopping list is ") + string(string(shopping_list)) + string(" and I am SHOPPING")));
	if (place_meeting(x,y + vsp,oColl_Main)) {
		vsp = RATE.STOP;	
	}
	else {
		vsp = -RATE.DEFAULT;
	}
	if (x != shopping_list[current_item].x) {
		if (shopping_list[current_item].x < x) {
			hsp = -RATE.DEFAULT;
		}
		else { 
			hsp = RATE.DEFAULT;
		}
	}
	else {
		if (place_meeting(x,y + vsp, oColl_Main))  {
			hsp = RATE.STOP;
			previous_state = "SHOPPING"
			state_switch(state_delay);
		}
	}
	x += hsp;
	y += vsp;
}

state = state_shop;