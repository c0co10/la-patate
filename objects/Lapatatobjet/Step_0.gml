xsp=0
ysp+=0.6
if (keyboard_check(vk_left) or keyboard_check(ord("A"))){

xsp=-10
}
if (keyboard_check(vk_right) or keyboard_check(ord("D"))){
	xsp=+10
	while keyboard_check(vk_right){
	xsp=xsp+1
	}
}
if place_meeting(x,y+1,soldelapatatobjet){
	ysp=0
	if (keyboard_check(vk_space) or keyboard_check(ord("W")) or keyboard_check(vk_up)){
	ysp=-20}
}
move_and_collide(xsp,ysp,soldelapatatobjet)
