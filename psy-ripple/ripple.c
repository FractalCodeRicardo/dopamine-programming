#include <raylib.h>
#define size 800

float time = 0.0;
float random = 0.0;
int main() {
  
  InitWindow(size, size, "Ripple");

  Shader shader = LoadShader(0, "ripple.glsl");
  
  int timeLoc = GetShaderLocation(shader, "time");
  int randomLoc = GetShaderLocation(shader, "random");
  while (!WindowShouldClose()) {

    time = GetTime();
    random = GetRandomValue(0, 100) / 100.0;
    SetShaderValue(shader, timeLoc, &time, SHADER_UNIFORM_FLOAT);
    SetShaderValue(shader, randomLoc, &random, SHADER_UNIFORM_FLOAT);

    BeginDrawing();
      BeginShaderMode(shader);
        DrawRectangle(0, 0, size, size, BLACK);
      EndShaderMode();
    EndDrawing();
  }

  CloseWindow();
}
