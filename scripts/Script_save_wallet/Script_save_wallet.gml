function Script_save_wallet(){
    ini_open("wallet.ini");
    ini_write_real("wallet", "key_wallet", max(0, global.key_wallet));
    ini_write_real("wallet", "cam_wallet", max(0, global.cam_wallet));

    for (var i = 0; i < array_length(global.key_wallet_claimed); i++) {
        ini_write_real("key_claimed", "A" + string(i), global.key_wallet_claimed[i]);
    }

    for (var c = 0; c < array_length(global.cam_wallet_claimed); c++) {
        ini_write_real("cam_claimed", "A" + string(c), global.cam_wallet_claimed[c]);
    }

    ini_close();
}

function Script_load_wallet(){
    global.key_wallet = 0;
    global.cam_wallet = 0;
    if (!variable_global_exists("KeyNumber")) {
        global.KeyNumber = array_create(28, false);
    }
    if (!variable_global_exists("CamNumber")) {
        global.CamNumber = array_create(50, false);
    }
    global.key_wallet_claimed = array_create(array_length(global.KeyNumber), false);
    global.cam_wallet_claimed = array_create(array_length(global.CamNumber), false);

    if (file_exists("wallet.ini")) {
        ini_open("wallet.ini");
        global.key_wallet = max(0, ini_read_real("wallet", "key_wallet", 0));
        global.cam_wallet = max(0, ini_read_real("wallet", "cam_wallet", 0));

        for (var i = 0; i < array_length(global.key_wallet_claimed); i++) {
            global.key_wallet_claimed[i] = ini_read_real("key_claimed", "A" + string(i), false);
        }

        for (var c = 0; c < array_length(global.cam_wallet_claimed); c++) {
            global.cam_wallet_claimed[c] = ini_read_real("cam_claimed", "A" + string(c), false);
        }

        ini_close();
    }
}

function Script_credit_key_wallet(_key_index){
    if (!variable_global_exists("key_wallet_claimed") || array_length(global.key_wallet_claimed) <= _key_index) {
        Script_load_wallet();
    }

    if (_key_index < 0 || _key_index >= array_length(global.key_wallet_claimed)) {
        return;
    }

    if (!global.key_wallet_claimed[_key_index]) {
        global.key_wallet_claimed[_key_index] = true;
        global.key_wallet += 1;
        Script_save_wallet();
    }
}

function Script_credit_cam_wallet(_cam_index){
    if (!variable_global_exists("cam_wallet_claimed") || array_length(global.cam_wallet_claimed) <= _cam_index) {
        Script_load_wallet();
    }

    if (_cam_index < 0 || _cam_index >= array_length(global.cam_wallet_claimed)) {
        return;
    }

    if (!global.cam_wallet_claimed[_cam_index]) {
        global.cam_wallet_claimed[_cam_index] = true;
        global.cam_wallet += 1;
        Script_save_wallet();
    }
}
