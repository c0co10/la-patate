xsp = 0;
ysp += 0.6;

var _on_ground = place_meeting(x, y + 3, soldelapatatobjet);
var _wall_left = place_meeting(x - 4, y, soldelapatatobjet);
var _wall_right = place_meeting(x + 4, y, soldelapatatobjet);

if (walljump_timer <= 0) {
    if (keyboard_check(vk_left) or keyboard_check(ord("A"))) {
        xsp = -10;
    }

    if (keyboard_check(vk_right) or keyboard_check(ord("D"))) {
        xsp = 10;
    }
}

if (_on_ground) {
    ysp = 0;

    if (keyboard_check_pressed(ord("W")) or keyboard_check_pressed(vk_up)) {
        ysp = -20;
    }
}

if (_wall_left or _wall_right) {
    if (keyboard_check_pressed(ord("W")) or keyboard_check_pressed(vk_up)) {
        ysp = -100;

        if (_wall_left && !place_meeting(x + 100, y, soldelapatatobjet)) {
            xsp = 100;
            walljump_timer = 15;
        }

        if (_wall_right && !place_meeting(x - 100, y, soldelapatatobjet)) {
            xsp = -100;
            walljump_timer = 15;
        }
    }
}

if (walljump_timer > 0) {
    walljump_timer -= 1;

    if (_wall_left) {
        xsp = 100;
    }

    if (_wall_right) {
        xsp = -100;
    }
}

var _wall_hit = move_and_collide(xsp, ysp, soldelapatatobjet, 4, 0, 0, 100, 100);

if (array_length(_wall_hit) > 0 && walljump_timer <= 0) {
    xsp = 0;
}

if (_on_ground == false && place_meeting(x, y + 3, soldelapatatobjet)) {
    ysp = 0;
}

if (place_meeting(x, y, Lemustacheleveluneobjet)) {

}