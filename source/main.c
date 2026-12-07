#include <3ds.h>
#include <stdio.h>

typedef enum {
    PROFILE_NINTENDO = 0,
    PROFILE_OLDTENDO,
    PROFILE_PRETENDO,
    PROFILE_CUSTOM,
    PROFILE_COUNT
} OldGoProfile;

static const char *PROFILE_NAMES[PROFILE_COUNT] = {
    "Nintendo Network",
    "OldTendo Network",
    "Pretendo",
    "Custom"
};

static void drawMenu(int selected, const char *status) {
    consoleClear();
    printf("\x1b[1;1H");
    printf("OldGo\n");
    printf("Network profile selector\n");
    printf("------------------------------\n\n");

    for (int i = 0; i < PROFILE_COUNT; i++) {
        printf("%s %s\n", i == selected ? ">" : " ", PROFILE_NAMES[i]);
    }

    printf("\n------------------------------\n");
    printf("D-Pad: select   A: choose\n");
    printf("START: exit\n\n");
    printf("Status: %s\n", status);
    printf("\nPrototype build: selection only.\n");
    printf("No system configuration is changed.");
}

int main(int argc, char **argv) {
    (void)argc;
    (void)argv;

    gfxInitDefault();
    consoleInit(GFX_TOP, NULL);

    int selected = PROFILE_NINTENDO;
    const char *status = "Ready";
    bool running = true;

    drawMenu(selected, status);

    while (aptMainLoop() && running) {
        hidScanInput();
        const u32 keys = hidKeysDown();

        if (keys & KEY_UP) {
            selected = (selected + PROFILE_COUNT - 1) % PROFILE_COUNT;
            drawMenu(selected, status);
        } else if (keys & KEY_DOWN) {
            selected = (selected + 1) % PROFILE_COUNT;
            drawMenu(selected, status);
        }

        if (keys & KEY_A) {
            // Profile switching is intentionally not implemented yet.
            // This prototype only confirms the selected menu item.
            status = "Profile selected (preview only)";
            drawMenu(selected, status);
        }

        if (keys & KEY_START) {
            running = false;
        }

        gspWaitForVBlank();
    }

    gfxExit();
    return 0;
}
