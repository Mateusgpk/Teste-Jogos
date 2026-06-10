longe=true
estado=noone
caminho_pronto=false
path_indexs=0
path=[]
block=noone
ob_per=noone

estado_parado = function()
{}

estado=estado_parado


timer=0;

estado_per = function (){
	if !caminho_pronto{
	if instance_exists(ob_car){
	ob_per=ob_car
	show_debug_message(["meu x:",x, "alvo:",ob_per.x,"...",ob_per.y])
	dis=[]
	dir = [+64,-64]
	varx=x;
	vary=y;
	distanciaIP=point_distance(x,y,ob_per.x,ob_per.y)
	
	block=[]
	
	function veriblock(){
		
	}
	direita= place_empty(varx+32,vary,ob_wall) && array_contains(block,)
	esquerda=place_empty(varx-32,vary,ob_wall)
	cima=place_empty(varx,vary+32,ob_wall)
	baixo=place_empty(varx,vary-32,ob_wall)
	
	for (n=0;k<distanciaIP div 32;k++){
		
		if (varx==ob_per.x){
			if (vary>ob_per.y){
				posy= varx * 10000 + vary;
				if (cima){array_push(dis,)}
				else if (direita){}
				else if (esquerda) {}
				else if (baixo){}
				else{}
			}else{
			
			}	
		} else if (varx>ob_per.x){
			if (vary==ob_per.y){
				
			}else if (vary>ob_per.y){
			
			}else{
			
			}	
		}else{
			if (vary==ob_per.y){
				
			}else if (vary>ob_per.y){
			
			}else{
			
			}
		}
	}
	
	
	for (k=0; k<10; k++){
		for (i = 0; i<4; i++){ 
			if i<2{
				if place_empty(varx+dir[i],vary,ob_wall){
					show_debug_message(["lugar limpo","x:",dir[i]])
					array_push(dis, {
					dist:  point_distance(varx+dir[i],vary,ob_per.x,ob_per.y),
					dx:i,})
				}
				else{
					if block!=noone {
						block={bx:varx+dir[i],by:vary}
					}
				}
			}
			else{
				if place_empty(varx,vary+dir[i-2],ob_wall){
					show_debug_message(["lugar limpo","y:",dir[i-2]])
					array_push(dis, {
					dist:  point_distance(varx,vary+dir[i-2],ob_per.x,ob_per.y),
					dx:i,
					})
				}
			}
		}
	menor = dis[0];
	for (var j = 0; j < array_length(dis); j++) {
		if (dis[j].dist < menor.dist) {
			menor = dis[j-best];
		}
	}
	menor=menor.dx
	dis=[]
	
	
	
		distAnte= point_distance(varx,vary,ob_car.x,ob_car.y)

	if menor>1{
		vary+=dir[menor-2]
		if array_length(path)<2{
			array_push(path, {dx: 0, dy: dir[menor-2]});
		}else{
			if path[array_length(path)-2]!=dir[menor-2]{
				array_push(path, {dx: 0, dy: dir[menor-2]});
				}
		
		}
	}else{
		varx+=dir[menor]
		if array_length(path)<2{
			array_push(path, {dx: dir[menor], dy:0});
		}
		else{
			if path[array_length(path)-2]!=dir[menor]{
				array_push(path, {dx: dir[menor], dy:0});
				}
			else{
				onde=block
				}

		}
	}
	distAtual= point_distance(varx,vary,ob_car.x,ob_car.y) 
	
	if distAnte<distAtual+32 {
		if best<array_length(dis){
		best++
		}else{
		}
	}


}
best=0
caminho_pronto=true
show_debug_message(["x:", varx, "y:", vary, ob_car.x,ob_car.y,dis,longe])
	}
	else{
		estado=estado_parado()
		}
}
}


function andar() {

    if (path_indexs >= array_length(path)) {
        caminho_pronto = false; 
        return;
    }

    timer++;

    if (timer >= room_speed/4) {
        timer = 0;

        var mov = path[path_indexs];

        x += mov.dx;
        y += mov.dy;

        path_indexs++;
    }
}