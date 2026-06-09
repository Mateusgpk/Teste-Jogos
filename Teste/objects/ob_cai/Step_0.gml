aper=mouse_check_button_pressed(mb_left)

estado();
if place_meeting(x,y,Object4)
{
	in=true
}
else
{
in=false
}
estado_press=function() 
{
		x=mouse_x
		y=mouse_y+32
		i=false
		var bloco=instance_place(mouse_x,mouse_y,ob_inv)
		
		if bloco !=noone  
		{
			
		if aper and not i and bloco.pai==true
		{
			estado=estado_parado
			x=bloco.x
			y=bloco.y
			bloco.pai=false
		}
 }		
}

if global.pinto==2 {
sprite_index= sp_cai_1}
if j==2 {
sprite_index= sp_cai
}
draw_text(mouse_x,mouse_y,global.pinto)
show_debug_message(global.pinto)



if aper and i and in
{
 estado=estado_press
 
} 

