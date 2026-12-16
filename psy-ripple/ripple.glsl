#version 330

out vec4 color;
uniform float time;


vec3 palette(in float t)
{ 
    vec3 a = vec3(0.5, 0.5, 0.5);
    vec3 b = vec3(0.5, 0.5, 0.5);
    vec3 c = vec3(2, 1, 0.5);
    vec3 d = vec3(0.5, 0.2, 0.25);
    return a + b*cos( 6.283185*(c*t+d) );
}


void main() {
  vec2 uv = gl_FragCoord.xy / 800.0;
  uv = uv - 0.5;

  float distortion = sin(uv.x * 3 * time * 1.4) + 
    cos(uv.y* 3 * time * 1.3);
  distortion = distortion * 0.1;
  float radius = length(uv);
  float distance = distortion + radius + time * 0.2;
  float circle = sin(distance * 100);
  float fade = 1 - smoothstep(0, 0.5, radius);

  float c = circle * fade;
  color = vec4(vec3(palette(c)), 1);
}
