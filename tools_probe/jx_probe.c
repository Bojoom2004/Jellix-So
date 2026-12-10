/* jx_probe.c — последовательная диагностика ABI ядер Jellix. */
#include "include_case.h"
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <errno.h>
#include <stddef.h>
#include <string.h>
#include <ctype.h>
#include <dirent.h>
#include <dlfcn.h>
#include <unistd.h>
#include "act_libs.h"
#include "act_hal.h"
#include "act_font5x7.h"
#include "jx_core.h"

#define SW 480
#define SH 320
#define PROBE_DIR "/mnt/card/jellix"
#define LIST_FILE PROBE_DIR "/probe.list"
#define REPORT_FILE PROBE_DIR "/probe_report.txt"
#define CSV_FILE PROBE_DIR "/probe.csv"
#define MAX_CORES 32
#define LINE_CAP 768
#define ROM_CAP 512
#define FRAMES 120

typedef struct {
    char so[ROM_CAP];
    char rom[ROM_CAP];
    char name[96];
} probe_item;

typedef struct {
    uint32_t dlopen_ms, dlsym_ms, info_ms, alloc_ms, init_ms, load_ms;
    uint32_t frames_ms, video_ms, audio_ms, state_size_ms;
    uint32_t state_save_ms, state_load_ms, unload_ms, dlclose_ms, rom_ms;
} timings;

static probe_item g_items[MAX_CORES];
static int g_count, g_done, g_exit;
static uint16_t g_pixels[SW * SH];
static jx_fb g_fb = { g_pixels, SW, SH, SW };
static act_hal g_hal;
static int g_win, g_dc;
static void report_line(const char *s);
static void core_log(int level, const char *message)
{
    char b[220];
    snprintf(b, sizeof b, "core[%d] %s", level, message ? message : "");
    report_line(b);
}

static uint32_t elapsed(uint32_t a, uint32_t b) { return b - a; }

static void report_line(const char *s)
{
    FILE *f = fopen(REPORT_FILE, "ab");
    if (f) { fprintf(f, "%s\n", s); fclose(f); }
}
static void log_step(const char *name, const char *step)
{
    char b[256];
    snprintf(b, sizeof b, "STEP | %s | %s", name, step);
    report_line(b);
}
static void progress(const char *name, const char *step)
{
    act_canvas cv;
    char b[160];
    snprintf(b, sizeof b, "%s: %s", name, step);
    memset(g_pixels, 0, sizeof g_pixels);
    cv.px = g_pixels; cv.w = SW; cv.h = SH;
    act_cv_text(&cv, 8, 148, 2, ACT_RGB565(255, 255, 255), b);
    if (g_dc) act_hal_video_present(&g_hal, &g_fb);
}
static void csv_field(FILE *f, const char *s)
{
    const char *p;
    fputc('"', f);
    for (p = s; *p; ++p) { if (*p == '"') fputc('"', f); fputc(*p, f); }
    fputc('"', f);
}
static void csv_header(void)
{
    FILE *f = fopen(CSV_FILE, "wb");
    if (!f) return;
    fputs("name,dlopen_rc,dlopen_ms,dlsym_rc,dlsym_ms,info_ms,rom_ms,alloc_ms,init_rc,init_ms,load_rc,load_ms,frames120_ms,fps,video_w,video_h,audio_rate,pairs_per_frame,state_rc,arena_peak_bytes,video_ms,audio_ms,state_size_ms,state_save_ms,state_load_ms,unload_ms,dlclose_ms\n", f);
    fclose(f);
}
static void result_row(const probe_item *it, const timings *t, int dlrc,
                       int symrc, int initrc, int loadrc, int vw, int vh,
                       uint32_t rate, size_t pairs, int state_rc,
                       size_t arena, double fps)
{
    FILE *f = fopen(CSV_FILE, "ab");
    if (!f) return;
    csv_field(f, it->name);
    fprintf(f, ",%d,%u,%d,%u,%u,%u,%u,%d,%u,%d,%u,%u,%.2f,%d,%d,%u,%lu,%d,%lu,%u,%u,%u,%u,%u,%u,%u\n",
        dlrc, (unsigned)t->dlopen_ms, symrc, (unsigned)t->dlsym_ms,
        (unsigned)t->info_ms, (unsigned)t->rom_ms, (unsigned)t->alloc_ms,
        initrc, (unsigned)t->init_ms, loadrc, (unsigned)t->load_ms,
        (unsigned)t->frames_ms, fps, vw, vh, (unsigned)rate,
        (unsigned long)pairs, state_rc, (unsigned long)arena,
        (unsigned)t->video_ms, (unsigned)t->audio_ms,
        (unsigned)t->state_size_ms, (unsigned)t->state_save_ms,
        (unsigned)t->state_load_ms, (unsigned)t->unload_ms,
        (unsigned)t->dlclose_ms);
    fclose(f);
    {
        char b[768];
        snprintf(b, sizeof b,
          "%s | %d | %d | %u | %d | %d | %.2f | %dx%d | %u | %lu | %d | %lu | dl=%u dlsym=%u rom=%u alloc=%u init=%u load=%u frames=%u video=%u audio=%u state_size=%u save=%u load=%u unload=%u close=%u",
          it->name, dlrc, symrc, (unsigned)t->info_ms, initrc, loadrc, fps,
          vw, vh, (unsigned)rate, (unsigned long)pairs, state_rc,
          (unsigned long)arena, (unsigned)t->dlopen_ms, (unsigned)t->dlsym_ms,
          (unsigned)t->rom_ms, (unsigned)t->alloc_ms, (unsigned)t->init_ms,
          (unsigned)t->load_ms, (unsigned)t->frames_ms, (unsigned)t->video_ms,
          (unsigned)t->audio_ms, (unsigned)t->state_size_ms,
          (unsigned)t->state_save_ms, (unsigned)t->state_load_ms, (unsigned)t->unload_ms,
          (unsigned)t->dlclose_ms);
        report_line(b);
    }
}

static int is_abs_mnt(const char *p) { return p && strncmp(p, "/mnt/", 5) == 0; }
static void basename_noext(const char *p, char *out, size_t cap)
{
    const char *s = strrchr(p, '/'); char *dot;
    snprintf(out, cap, "%s", s ? s + 1 : p);
    dot = strrchr(out, '.'); if (dot) *dot = 0;
}
static int add_item(const char *so, const char *rom)
{
    probe_item *it;
    if (g_count >= MAX_CORES || !is_abs_mnt(so) || !is_abs_mnt(rom)) return -1;
    it = &g_items[g_count++];
    snprintf(it->so, sizeof it->so, "%s", so);
    snprintf(it->rom, sizeof it->rom, "%s", rom);
    basename_noext(so, it->name, sizeof it->name);
    return 0;
}
static int parse_list(void)
{
    FILE *f = fopen(LIST_FILE, "rb");
    char line[LINE_CAP], so[ROM_CAP], rom[ROM_CAP];
    if (!f) return -1;
    while (fgets(line, sizeof line, f) && g_count < MAX_CORES) {
        char *p = line, *q;
        while (isspace((unsigned char)*p)) ++p;
        if (!*p || *p == '#') continue;
        q = p; while (*q && !isspace((unsigned char)*q)) ++q;
        if (!*q) continue;
        *q++ = 0;
        while (isspace((unsigned char)*q)) ++q;
        { char *e = q; while (*e && !isspace((unsigned char)*e)) ++e; *e = 0; }
        snprintf(so, sizeof so, "%s", p);
        snprintf(rom, sizeof rom, "%s", q);
        (void)add_item(so, rom);
    }
    fclose(f);
    return g_count;
}
static int first_rom(const char *system, char *out, size_t cap)
{
    char dirpath[160];
    DIR *d; struct dirent *e;
    snprintf(dirpath, sizeof dirpath, "/mnt/card/game/%s", system);
    d = opendir(dirpath);
    if (!d) return -1;
    while ((e = readdir(d)) != NULL) {
        if (e->d_name[0] == '.') continue;
        if (snprintf(out, cap, "%s/%s", dirpath, e->d_name) < (int)cap) {
            closedir(d); return 0;
        }
    }
    closedir(d);
    return -1;
}
static void defaults(void)
{
    static const struct { const char *so, *system; } defs[] = {
        { "nes.so", "nes" }, { "nes_qn.so", "nes" },
        { "gb.so", "gb" }, { "snes.so", "snes" }, { "md.so", "md" }
    };
    unsigned i;
    for (i = 0; i < sizeof defs / sizeof defs[0] && g_count < MAX_CORES; ++i) {
        char so[ROM_CAP], rom[ROM_CAP];
        snprintf(so, sizeof so, "/mnt/card/jellix/cores/%s", defs[i].so);
        if (first_rom(defs[i].system, rom, sizeof rom) == 0)
            (void)add_item(so, rom);
    }
}
static uint8_t *read_rom(const char *path, size_t *size)
{
    FILE *f = fopen(path, "rb");
    long n; uint8_t *p;
    if (!f) return NULL;
    if (fseek(f, 0, SEEK_END) != 0 || (n = ftell(f)) <= 0 ||
        fseek(f, 0, SEEK_SET) != 0) { fclose(f); return NULL; }
    p = (uint8_t *)malloc((size_t)n);
    if (!p) { fclose(f); return NULL; }
    if (fread(p, 1, (size_t)n, f) != (size_t)n) {
        free(p); fclose(f); return NULL;
    }
    fclose(f); *size = (size_t)n; return p;
}

static void probe_one(const probe_item *it)
{
    timings t; void *dso = NULL, *mem = NULL; uint8_t *rom = NULL, *state = NULL;
    size_t rom_n = 0, arena = 0, state_n = 0, pairs = 0;
    const jx_core_api *api = NULL; const jx_core_info *info = NULL;
    const jx_core_api *(*get_api)(void) = NULL;
    jx_core_env env;
    uint32_t a, b, rate = 0; int dlrc = -1, symrc = -1, initrc = -999;
    int loadrc = -999, state_rc = -999, vw = 0, vh = 0, stride = 0;
    int initialized = 0, loaded = 0, i; const uint16_t *pixels = NULL;
    double fps = 0.0;
    memset(&t, 0, sizeof t);
    log_step(it->name, "dlopen begin"); progress(it->name, "dlopen");
    a = act_hal_now_ms(); dso = dlopen(it->so, RTLD_NOW); b = act_hal_now_ms();
    t.dlopen_ms = elapsed(a, b); dlrc = dso ? 0 : -1;
    log_step(it->name, dso ? "dlopen ok" : "dlopen FAILED");
    if (!dso) goto finish;

    log_step(it->name, "dlsym jx_core_get_api begin"); progress(it->name, "dlsym");
    a = act_hal_now_ms();
    get_api = (const jx_core_api *(*)(void))dlsym(dso, "jx_core_get_api");
    b = act_hal_now_ms(); t.dlsym_ms = elapsed(a, b); symrc = get_api ? 0 : -1;
    log_step(it->name, get_api ? "dlsym ok" : "dlsym FAILED");
    if (!get_api) goto finish;
    api = get_api();
    if (!api || api->api_version != JX_CORE_API_VERSION || !api->info ||
        !api->init || !api->load || !api->run_frame || !api->video ||
        !api->audio || !api->unload) {
        log_step(it->name, "API table invalid/version mismatch"); api = NULL; goto finish;
    }

    log_step(it->name, "info begin"); progress(it->name, "info");
    a = act_hal_now_ms(); info = api->info(); b = act_hal_now_ms();
    t.info_ms = elapsed(a, b);
    if (!info) { log_step(it->name, "info FAILED/null"); goto finish; }
    rate = info->audio_rate;
    arena = info->mem_needed;
    log_step(it->name, "info ok");

    log_step(it->name, "ROM read begin"); progress(it->name, "ROM read");
    a = act_hal_now_ms(); rom = read_rom(it->rom, &rom_n); b = act_hal_now_ms();
    t.rom_ms = elapsed(a, b);
    log_step(it->name, rom ? "ROM read ok" : "ROM read FAILED");
    if (!rom) goto finish;

    log_step(it->name, "malloc arena begin"); progress(it->name, "malloc");
    a = act_hal_now_ms(); mem = malloc(arena ? arena : 1u); b = act_hal_now_ms();
    t.alloc_ms = elapsed(a, b);
    if (!mem) { log_step(it->name, "malloc FAILED"); goto finish; }
    log_step(it->name, "malloc ok");

    memset(&env, 0, sizeof env); env.log = core_log;
    log_step(it->name, "init begin"); progress(it->name, "init");
    a = act_hal_now_ms(); initrc = api->init(&env, mem, arena); b = act_hal_now_ms();
    t.init_ms = elapsed(a, b); initialized = (initrc == 0);
    { char s[80]; snprintf(s, sizeof s, "init rc=%d", initrc); log_step(it->name, s); }
    if (!initialized) goto finish;

    log_step(it->name, "load begin"); progress(it->name, "load");
    a = act_hal_now_ms(); loadrc = api->load(rom, rom_n, it->rom); b = act_hal_now_ms();
    t.load_ms = elapsed(a, b);
    { char s[80]; snprintf(s, sizeof s, "load rc=%d", loadrc); log_step(it->name, s); }
    if (loadrc != 0) goto finish;
    loaded = 1;

    log_step(it->name, "post-load info begin"); progress(it->name, "post-load info");
    a = act_hal_now_ms(); info = api->info(); b = act_hal_now_ms();
    if (info) {
        char s[192];
        rate = info->audio_rate;
        snprintf(s, sizeof s,
                 "post-load info | fps=%u | audio_rate=%u | max=%ux%u",
                 (unsigned)info->fps, (unsigned)info->audio_rate,
                 (unsigned)info->max_w, (unsigned)info->max_h);
        report_line(s);
    } else {
        log_step(it->name, "post-load info FAILED/null");
    }

    log_step(it->name, "run_frame x120 begin"); progress(it->name, "120 frames");
    a = act_hal_now_ms();
    for (i = 0; i < FRAMES; ++i) api->run_frame(0);
    b = act_hal_now_ms(); t.frames_ms = elapsed(a, b);
    if (t.frames_ms) fps = (double)FRAMES * 1000.0 / (double)t.frames_ms;
    log_step(it->name, "run_frame x120 complete");

    log_step(it->name, "video begin"); progress(it->name, "video");
    a = act_hal_now_ms(); pixels = api->video(&vw, &vh, &stride); b = act_hal_now_ms();
    t.video_ms = elapsed(a, b);
    if (!pixels || vw <= 0 || vh <= 0 || stride < vw) { vw = vh = 0; }
    log_step(it->name, pixels ? "video returned" : "video FAILED/null");

    log_step(it->name, "audio begin"); progress(it->name, "audio");
    {
        int16_t *audio_buf = (int16_t *)malloc(32768u * 2u * sizeof(int16_t));
        if (audio_buf) {
            a = act_hal_now_ms();
            pairs = api->audio(audio_buf, 32768u);
            b = act_hal_now_ms(); t.audio_ms = elapsed(a, b);
            free(audio_buf);
            log_step(it->name, "audio complete");
        } else {
            log_step(it->name, "audio buffer malloc FAILED");
        }
    }

    log_step(it->name, "state_size begin"); progress(it->name, "state");
    a = act_hal_now_ms(); state_n = api->state_size ? api->state_size() : 0; b = act_hal_now_ms();
    t.state_size_ms = elapsed(a, b);
    if (state_n && api->state_save && api->state_load) {
        state = (uint8_t *)malloc(state_n);
        if (state) {
            log_step(it->name, "state_save begin"); progress(it->name, "state_save");
            a = act_hal_now_ms(); state_rc = api->state_save(state, state_n); b = act_hal_now_ms();
            t.state_save_ms = elapsed(a, b);
            { char s[80]; snprintf(s, sizeof s, "state_save rc=%d", state_rc); log_step(it->name, s); }
            if (state_rc == 0) {
                log_step(it->name, "state_load begin"); progress(it->name, "state_load");
                a = act_hal_now_ms(); state_rc = api->state_load(state, state_n); b = act_hal_now_ms();
                t.state_load_ms = elapsed(a, b);
                { char s[80]; snprintf(s, sizeof s, "state_load rc=%d", state_rc); log_step(it->name, s); }
            }
        } else { state_rc = -ENOMEM; log_step(it->name, "state buffer malloc FAILED"); }
    } else { state_rc = -2; log_step(it->name, "state unsupported"); }

finish:
    if (state) free(state);
    if (loaded || initialized) {
        log_step(it->name, "unload begin"); progress(it->name, "unload");
        a = act_hal_now_ms(); api->unload(); b = act_hal_now_ms();
        t.unload_ms = elapsed(a, b); log_step(it->name, "unload complete");
    }
    if (mem) free(mem);
    if (rom) free(rom);
    if (dso) {
        log_step(it->name, "dlclose begin"); progress(it->name, "dlclose");
        a = act_hal_now_ms(); dlclose(dso); b = act_hal_now_ms();
        t.dlclose_ms = elapsed(a, b); log_step(it->name, "dlclose complete");
    }
    result_row(it, &t, dlrc, symrc, initrc, loadrc, vw, vh, rate,
               pairs / FRAMES, state_rc, arena, fps);
}

static void key_cb(gui_wm_message_t *msg)
{
    if (msg->msgid == WM_MSG_KEY) {
        clear_key_msg_queue(-1, -1);
        if (g_done) { g_exit = 1; exit_msg_loop(); }
    } else gui_wm_default_callback(msg);
}
static int sys_proc(msg_apps_t *msg)
{
    msg_reply_t r;
    memset(&r, 0, sizeof r);
    switch ((int)msg->type) {
    case MSG_SET_APP_FOREGROUND_SYNC:
        r.type = MSG_REPLY_SUCCESS; reply_sync_msg(&r);
        if (g_win) gui_wm_set_focus(g_win); break;
    case MSG_SET_APP_FOREGROUND:
        if (g_win) gui_wm_set_focus(g_win); break;
    case MSG_SET_APP_BACKGROUND_SYNC:
    case MSG_SET_APP_BACKGROUND:
        r.type = MSG_REPLY_SUCCESS; reply_sync_msg(&r); break;
    case MSG_ACTIVE_SYNC:
        r.type = MSG_REPLY_SUCCESS; reply_sync_msg(&r); break;
    case MSG_APP_QUIT: g_exit = 1; exit_msg_loop(); break;
    default: break;
    }
    return 0;
}

int main(int argc, const char *argv[])
{
    msg_apps_t msg;
    int i;
    (void)argv;
    if (!act_lib_init(NULL)) { act_lib_deinit(); return 0; }
    (void)applib_init(argc, argv, APP_TYPE_GUI);
    g_win = gui_wm_create_window(0, 0, SW, SH, WM_CREATE_SHOW, key_cb, 0);
    if (g_win) { gui_wm_set_focus(g_win); g_dc = gui_dc_get((unsigned short)g_win); }
    (void)act_hal_init(&g_hal, g_win, g_dc, SW, SH);
    register_sys_dispatcher((sys_msg_proc)sys_proc);

    { FILE *f = fopen(REPORT_FILE, "wb"); if (f) {
        fputs("Jellix core probe report\n", f);
        fputs("fps: скорость ядра по 120 run_frame без video present и масштабирования\n", f);
        fputs("name | dlopen rc | dlsym rc | info ms | init rc | load rc | fps | video | audio_rate | pairs/frame | state rc | arena bytes | stage times ms\n", f);
        fclose(f);
    } }
    csv_header();
    if (parse_list() < 0) defaults();
    if (g_count == 0) report_line("ERROR | no probe entries and no default ROMs found");
    for (i = 0; i < g_count; ++i) probe_one(&g_items[i]);

    report_line("DONE | all configured cores processed");
    progress("DONE", "press any key to exit");
    g_done = 1;
    while (!g_exit && get_msg(&msg) == true) dispatch_msg(&msg);

    unregister_sys_dispatcher();
    if (g_win) gui_wm_delete_window(g_win);
    act_hal_shutdown(&g_hal);
    applib_quit();
    act_lib_deinit();
    return 0;
}
