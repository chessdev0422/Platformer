if (!view_enabled || view_camera[0] == -1) exit;

var _camera = view_camera[0];

var _cameraX = camera_get_view_x(_camera);
var _cameraY = camera_get_view_y(_camera);

for (var i = 0; i < array_length(parallaxLayers); i++) {
    var _layer = parallaxLayers[i];

    if (_layer.layerId == -1) continue;

    layer_x(
        _layer.layerId,
        _layer.baseX + _cameraX * (1 - _layer.xSpeed)
    );

    layer_y(
        _layer.layerId,
        _layer.baseY + _cameraY * (1 - _layer.ySpeed)
    );
}