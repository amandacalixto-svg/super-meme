/// scr_get_instance_layer()
function scr_get_instance_layer() {
    if (!layer_exists("Instances")) {
        layer_create(0, "Instances");
    }
    return "Instances";
}
