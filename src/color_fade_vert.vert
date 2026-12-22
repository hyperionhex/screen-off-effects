uniform mat4 proj_matrix;
uniform mat4 tex_matrix;
attribute vec2 position;
attribute vec2 uv;
varying highp vec2 UV;
void main()
{
    UV = uv;
    gl_Position = proj_matrix * vec4(position.x, position.y, 0.0, 1.0);
}
