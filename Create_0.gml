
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
	
	//if (place_meeting(x,y + vsp,oColl_Main)) {
	//	vsp = RATE.STOP;
	//	switch (sign(hsp)) {
	//		case 1 :
	//			sprite_index = sSkeleton_Right_1;
	//			image_speed = RATE.DEFAULT;
	//		break;
			
	//		case -1 :
	//			sprite_index = sSkeleton_Left_1;
	//			image_speed = RATE.DEFAULT;
	//		break;
			
	//		case 0 : 
	//			sprite_index = sSkeleton_Up_1;
	//			image_index = 0;
	//			image_speed = RATE.STOP;
	//		break;
	//	}
	//	//image_index = 0;
	//	//image_speed = RATE.STOP;
	//}
	//else {
	//	vsp = -RATE.DEFAULT;
	//	sprite_index = sSkeleton_Up_1;
	//	image_speed = RATE.DEFAULT;
	//}
	//if (x != shopping_list[current_item].x) {
	//	if (shopping_list[current_item].x < x) {
	//		hsp = -RATE.DEFAULT;
	//		if (!place_meeting(x,y + vsp,oColl_Main)) {
	//			sprite_index = sSkeleton_Up_1;
	//		}
	//		else {
	//			switch (sign(hsp)) {
	//				case 1 :
	//					sprite_index = sSkeleton_Right_1;
	//					image_speed = RATE.DEFAULT;
	//				break;
			
	//				case -1 :
	//					sprite_index = sSkeleton_Left_1;
	//					image_speed = RATE.DEFAULT;
	//				break;
			
	//				case 0 : 
	//					sprite_index = sSkeleton_Up_1;
	//					image_index = 0;
	//					image_speed = RATE.STOP;
	//				break;
	//			}				
	//		}
	//		image_speed = RATE.DEFAULT;
	//	}
	//	else { 
	//		hsp = RATE.DEFAULT;
	//		if (!place_meeting(x,y + vsp,oColl_Main)) {
	//			sprite_index = sSkeleton_Up_1;
	//		}
	//		else {
	//			switch (sign(hsp)) {
	//				case 1 :
	//					sprite_index = sSkeleton_Right_1;
	//					image_speed = RATE.DEFAULT;
	//				break;
			
	//				case -1 :
	//					sprite_index = sSkeleton_Left_1;
	//					image_speed = RATE.DEFAULT;
	//				break;
			
	//				case 0 : 
	//					sprite_index = sSkeleton_Up_1;
	//					image_index = 0;
	//					image_speed = RATE.STOP;
	//				break;
	//			}				
	//		}
	//		image_speed = RATE.DEFAULT;
	//		image_speed = RATE.DEFAULT;
	//	}
	//}
	//else {
	//	if (place_meeting(x,y + vsp, oColl_Main))  {
	//		hsp = RATE.STOP;
	//		previous_state = "SHOPPING"
	//		sprite_index = sSkeleton_Up_1;
	//		image_speed = RATE.STOP;
	//		image_index = 0;
	//		state_switch(state_delay);
	//	}
	//}
	x += hsp;
	y += vsp;
}

state = state_shop;