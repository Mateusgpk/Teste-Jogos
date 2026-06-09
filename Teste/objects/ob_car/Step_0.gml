rig=keyboard_check(ord("D"))
up=keyboard_check(ord("W"))
dow=keyboard_check(ord("S"))
lef=keyboard_check(ord("A"))
hspd=(rig-lef)*spd
vspd=(dow-up)*spd

if keyboard_check(ord("F")){
	room_restart()
	global.pinto=0
}


if place_meeting(x+hspd,y,ob_wall) 
{

	while(!place_meeting(x+sign(hspd),y,ob_wall))
	{
		x+=sign(hspd)	
	}
	hspd=0
}
x+=hspd
if place_meeting(x,y+vspd,ob_wall) 
{

	while(!place_meeting(x,y+sign(vspd),ob_wall))
	{
		y+=sign(vspd)	
	}
	vspd=0
}
y+=vspd

if hspd!=0{
image_xscale=(sign(hspd))
}


