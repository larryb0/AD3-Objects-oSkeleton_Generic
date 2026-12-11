image_speed = RATE.STOP;

requestor_id = 0;
vsp = -1;
alarm_live = false;
target = oRed_Onions;
shopping_list = [oRed_Onions, oLemons, oOranges]
current_item = 0;

state_idle = function () {
	show_debug_message("IDLE")
}

state_delay = function () {
	if (alarm_live = false) {
		alarm[0] = game_get_speed(gamespeed_fps) * 1;
		alarm_live = true;
	}
	show_debug_message("DELAY")
}

state_shop = function () {
	if (place_meeting(x,y + vsp,oColl_Main)) {
		vsp = 0;	
	}
	else {
		vsp = -1;
	}
	if (x != shopping_list[current_item].x) {
		if (shopping_list[current_item].x < x) {
			hsp = -1;
		}
		else { 
			hsp = 1;
		}
	}
	else {
		hsp = 0;
		state_switch(state_delay);
	}
	x += hsp;
	y += vsp;
	
	show_debug_message(string("SHOP"))
}

state = state_shop;