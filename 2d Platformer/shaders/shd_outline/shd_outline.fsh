//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform vec2 u_outline_offset;
uniform vec4 u_outline_color;

void main()
{
    vec4 baseColor = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord );

    if (baseColor.a > 0.0) {
        gl_FragColor = baseColor;
    } else {
        float alpha = 0.0;
        
        alpha += texture2D( gm_BaseTexture, vec2(v_vTexcoord.x + u_outline_offset.x, v_vTexcoord.y) ).a;
        alpha += texture2D( gm_BaseTexture, vec2(v_vTexcoord.x - u_outline_offset.x, v_vTexcoord.y) ).a;
        alpha += texture2D( gm_BaseTexture, vec2(v_vTexcoord.x, v_vTexcoord.y + u_outline_offset.y) ).a;
        alpha += texture2D( gm_BaseTexture, vec2(v_vTexcoord.x, v_vTexcoord.y - u_outline_offset.y) ).a;
		
		alpha += texture2D( gm_BaseTexture, vec2(v_vTexcoord.x + u_outline_offset.x, v_vTexcoord.y + u_outline_offset.y) ).a;
        alpha += texture2D( gm_BaseTexture, vec2(v_vTexcoord.x - u_outline_offset.x, v_vTexcoord.y - u_outline_offset.y) ).a;
        alpha += texture2D( gm_BaseTexture, vec2(v_vTexcoord.x - u_outline_offset.x, v_vTexcoord.y + u_outline_offset.y) ).a;
        alpha += texture2D( gm_BaseTexture, vec2(v_vTexcoord.x + u_outline_offset.x, v_vTexcoord.y - u_outline_offset.y) ).a;

        if (alpha > 0.0) {
            gl_FragColor = u_outline_color;
        } else {
            gl_FragColor = vec4(0.0);
        }
    }
}
