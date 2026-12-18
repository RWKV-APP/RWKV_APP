#include "my_application.h"

int main(int argc, char** argv) {
  // On WSLg, Mesa's software rasterizer can consume every logical core
  // while a streamed reply is repainted. Leave CPU time for inference.
  // Set this before GTK initializes Mesa, honoring an explicit user value.
  if (g_getenv("WSL_DISTRO_NAME") != nullptr) {
    g_setenv("LP_NUM_THREADS", "2", FALSE);
  }
  g_autoptr(MyApplication) app = my_application_new();
  return g_application_run(G_APPLICATION(app), argc, argv);
}
