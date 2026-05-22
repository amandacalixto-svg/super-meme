/// scr_get_day_phase()
function scr_get_day_phase() {
    var _p = clamp(global.day_progress, 0, 1);

    if (_p < 0.33) return "MANHA";
    if (_p < 0.66) return "TARDE";
    return "NOITE";
}
