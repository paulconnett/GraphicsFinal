varying vec2 our_uv;
varying vec3 our_pos;
uniform float time;
void main(){
    our_uv=uv;
    our_pos=position+normal*fract(time)*0.8;
    gl_Position = projectionMatrix * modelViewMatrix*vec4(our_pos,1.0);
}
