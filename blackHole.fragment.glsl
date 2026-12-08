// FLAME EFFECT CODE FROM FRANCESCO MICHELINI'S REPO BELOW
// https://github.com/kekkorider/threejs-flame-shader

varying vec2 our_uv;
uniform float time;

// BASE COLOR
uniform vec3 diffuse;

uniform vec3 u_FlameColor;
uniform float opacity;
uniform sampler2D map;

// NOISE IMAGE. GIVES THE MOVING FLAME EFFECT
uniform sampler2D t_noise;

// DRIFT EFFECT COUNTER FOR FLAMES
uniform float u_time;

// PLANET BURN TIME FOR FLAMES
uniform float burn;

void main() {
    // PLACE COLOR AND OPACITY INTO ONE VALUE
    vec4 diffuseColor = vec4(diffuse, opacity);

    // CURRENT UV COORD COLOR MAPPING
    vec4 mapColor = texture2D(map, our_uv);

    // SETS THE BASE BURN COLOR THAT IS EATEN AWAY
    vec3 outgoingLight = diffuseColor.rgb * mapColor.rgb;

    // SETS BURN TIMING FOR EACH PIXEL
    vec4 tNoise = texture2D(t_noise, our_uv*vec2(4.0,2.0)+vec2(u_time* -0.2, u_time*0.1));

    // DETERMINES WHEN EACH PIXEL BURNS LOW=BURNED HIGH=UNBURNED
    float mixValue = (1.0 - burn - fract(time))*1.5 - tNoise.b;

    // SETS EDGE FOR FLAMES
    float flameFalloff = smoothstep(0.45, 0.48, mixValue);

    // CHANGES FLAME TEXTURE BURNED/UNBURNED
    outgoingLight = mix(outgoingLight, u_FlameColor+u_FlameColor, 1.0 - flameFalloff);

    // BURN TRANSPARENCY EFFECT. BURNED PIXELS DISAPEAR
    float alphaFalloff = smoothstep(0.3, 0.4, mixValue);
    
    // HAND OVER PIXEL TO SCREEN
    gl_FragColor = vec4(outgoingLight, alphaFalloff*diffuseColor.a);
}
