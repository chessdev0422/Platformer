parallaxLayers = [
    {
        layerName: "BG_Far",
        xSpeed: 0.10,
        ySpeed: 0.10
    },
    {
        layerName: "BG_Back",
        xSpeed: 0.25,
        ySpeed: 0.20
    },
    {
        layerName: "BG_Mid",
        xSpeed: 0.50,
        ySpeed: 0.40
    },
    {
        layerName: "Asset_Back",
        xSpeed: 0.65,
        ySpeed: 0.55
    },
    {
        layerName: "Asset_Mid",
        xSpeed: 0.80,
        ySpeed: 0.75
    },
    {
        layerName: "Asset_Fore",
        xSpeed: 1.15,
        ySpeed: 1.15
    }
];

for (var i = 0; i < array_length(parallaxLayers); i++) {
    var _layer = layer_get_id(parallaxLayers[i].layerName);

    parallaxLayers[i].layerId = _layer;

    if (_layer != -1) {
        parallaxLayers[i].baseX = layer_get_x(_layer);
        parallaxLayers[i].baseY = layer_get_y(_layer);
    }
}