/// @description Insert description here
// You can write your code in this editor


//draw_text(x,y+140,string(myHealth))

//draw_text(x,y+130,string(speed))

if myState =EnemyState.Shielded{
	
draw_sprite_ext(Spr_flames_boss,-1,x,y+sprite_height/2,.5,.5,0,c_white,1)	
	
if move_right{
	
	draw_sprite_ext(Spr_flames_boss,-1,x-sprite_height/2,y,.5,.5,270,c_white,1)	
	
} else if move_left{
	
	draw_sprite_ext(Spr_flames_boss,-1,x+sprite_height/2,y,.5,.5,90,c_white,1)	
	
}
	
} else if myState =EnemyState.Dropping{
	
	draw_sprite_ext(Spr_flames_boss,-1,x,y-sprite_height/2,.5,.5,180,c_white,1)	
}



draw_self()

if (myState == EnemyState.Death)
{
    expl_frame += expl_speed;

    var frames = sprite_get_number(Spr_xplosion);

    // when animation finishes ONE FULL CYCLE
    if (expl_frame >= frames)
    {
        expl_frame = 0;

        // 🔥 generate NEW positions
        for (var i = 0; i < expl_count; i++)
        {
            expl_off_x[i] = random_range(-sprite_width / 2, sprite_width / 2);
            expl_off_y[i] = random_range(-sprite_height / 2, sprite_height / 2);
        }
    }

    for (var i = 0; i < expl_count; i++)
    {
        draw_sprite(
            Spr_xplosion,
            floor(expl_frame),
            x + expl_off_x[i],
            y + expl_off_y[i]
        );
    }
}

