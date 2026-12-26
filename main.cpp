#include <stdint.h>

extern "C" {
int32_t sceSystemServiceHideSplashScreen(void);
int32_t sceSystemServiceLaunchWebBrowser(const char *uri, void *param);
int32_t sceKernelUsleep(uint32_t us);
}

int main() {
    sceSystemServiceHideSplashScreen();
    sceKernelUsleep(2000000);
    sceSystemServiceLaunchWebBrowser("__URL__", 0);
    for (;;) sceKernelUsleep(1000000);
}
