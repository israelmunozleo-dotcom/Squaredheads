function Script_GetUnstuck_clones(_col_obj, _xSpd, _ySpd) {
    if (!place_meeting(x, y, _col_obj)) return;

    var _bounce    = .5;  // agresividad del rebote (ajusta a tu gusto)
    var _found     = false;
    var _nx        = x;
    var _ny        = y;
    var _best_dist = 999999;

    // Busca la salida MÁS CERCANA entre todas las direcciones
    var _dirs = [
        [  1,  0 ],  // Right
        [ -1,  0 ],  // Left
        [  0, -1 ],  // Up
        [  0,  1 ],  // Down
        [  1, -1 ],  // TopRight
        [ -1, -1 ],  // TopLeft
        [  1,  1 ],  // BottomRight
        [ -1,  1 ],  // BottomLeft
    ];

    for (var d = 0; d < array_length(_dirs); d++) {
        var _dx = _dirs[d][0];
        var _dy = _dirs[d][1];

        for (var i = 1; i < 8; i++) {
            if (!place_meeting(x + _dx * i, y + _dy * i, _col_obj)) {
                var _dist = i;
                if (_dist < _best_dist) {
                    _best_dist = _dist;
                    _nx        = x + _dx * i;
                    _ny        = y + _dy * i;
                    // Impulso: invierte y amplifica la velocidad en esa dirección
                    _xSpd      = _dx * abs(_xSpd) * _bounce + _dx * 1;
                    _ySpd      = _dy * abs(_ySpd) * _bounce + _dy * 1;
                    _found     = true;
                }
                break; // ya encontró el mínimo en esta dirección, pasa a la siguiente
            }
        }
    }

    if (_found) {
        x = _nx;
        y = _ny;
    }

    return [ _xSpd, _ySpd ];
}