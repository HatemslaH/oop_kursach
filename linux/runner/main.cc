#include "my_application.h"

int main(int argc, char** argv) {
#ifdef GDK_WINDOWING_X11
  // On Hyprland, Flutter's Wayland subsurface can disappear for a frame
  // during resize. XWayland composites the Flutter texture with the GTK window.
  // Respect explicit backend choices except for Omarchy's default list.
  const gchar* backends = g_getenv("GDK_BACKEND");
  if (g_getenv("HYPRLAND_INSTANCE_SIGNATURE") != nullptr &&
      g_getenv("DISPLAY") != nullptr &&
      (backends == nullptr || g_strcmp0(backends, "wayland,x11,*") == 0)) {
    g_setenv("GDK_BACKEND", "x11,wayland", TRUE);
  }
#endif

  g_autoptr(MyApplication) app = my_application_new();
  return g_application_run(G_APPLICATION(app), argc, argv);
}
