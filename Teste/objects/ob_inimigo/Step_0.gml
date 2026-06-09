estado();

campo_de_visao=function(_largura,_altura,_xscale)
{
	var _x1,_y1,_x2,_y2
	_x1=x;
	_y1=y+ _altura/ sprite_height/2
	_x2=_x1+_largura * _xscale;
	_y2=_y1 + _altura;
	
	var _alvo = collision_rectangle(x-200,y-100,x+200,y+200,ob_car, 0, 1)
	
    show_debug_message(_alvo);
	return _alvo;
}

alvo = campo_de_visao(300,2*sprite_height,1);



if alvo {
	estado=estado_per
}

andar()

