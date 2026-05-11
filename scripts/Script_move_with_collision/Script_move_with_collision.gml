function Script_move_with_collision(_obj)
{
    var move, s;

    // --- Horizontal ---
    move = xSpeed;
    s = sign(move);

    repeat (abs(move))
    {
        if (!place_meeting(x + s, y, _obj)){
     
		}  else
        {
            xSpeed = 0;
            break;
        }
    }

    // --- Vertical ---
    move = ySpeed;
    s = sign(move);

    repeat (abs(move))
    {
        if (!place_meeting(x, y + s, _obj)){
         
		}  else
        {
            ySpeed = 0;
            break;
        }
    }
}
