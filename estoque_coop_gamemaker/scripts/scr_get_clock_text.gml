/// scr_get_clock_text()
/// Converte progresso do dia em horario entre 08:00 e 22:00.
function scr_get_clock_text() {
    var _p = clamp(global.day_progress, 0, 1);
    var _start_min = 8 * 60;
    var _end_min = 22 * 60;

    var _m = floor(lerp(_start_min, _end_min, _p));
    var _h = _m div 60;
    var _mm = _m mod 60;

    var _hs = string(_h);
    var _ms = string(_mm);
    if (_h < 10) _hs = "0" + _hs;
    if (_mm < 10) _ms = "0" + _ms;

    return _hs + ":" + _ms;
}
