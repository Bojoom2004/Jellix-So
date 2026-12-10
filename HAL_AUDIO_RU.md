# HAL_AUDIO_RU — аудиотракт X350 по исходникам Jellix

Источник: `source.zip` → `source/act/act_audio.h`, `act_audio.c`, `audio_tone_test.c`, `act_hal.c`, `jlxe_main.c`.
Пометки: **[СТАТИКА-ИСТОЧНИК]** — прямо из исходного кода; **[ГИПОТЕЗА]** — не проверено на консоли.

## 0. Две важные поправки

1. **Команды аудиотракта — не команды из SDK `sound.h`.** [СТАТИКА-ИСТОЧНИК] Прошивка использует пространство `0x4D414F00+N` («MAO»+N), а не `0x414F00+N`. Прямая пометка в `act_hal.c:353`: «Команды прошивки 0x4d414f00+N, НЕ константы sound.h». Старый вариант `jx_audio.c` с `AO_CMD_INIT=0x414F00` неверен.
2. **`/dev/ada` — штатный интерфейс DAC, а не выдуманный путь.** [СТАТИКА-ИСТОЧНИК] `act_hal.c:170` включает `<ada.h>`; используются `DACIO_GET_VOLUME`, `DACIO_SET_VOLUME`, `DACIO_SET_MUTE`, диапазон аппаратной громкости 0..31. Ошибка `unavailable` означает, что `fopen("/dev/ada","r+")` вернул NULL в момент вызова. Наличие интерфейса в SDK не гарантирует, что устройство доступно в каждом окружении.

## 1. Команды, структура и формат PCM

| шаг/поле | значение | файл:строка |
|---|---|---|
| `AO_X_INIT` | `0x4D414F01` | `act_audio.h:9` |
| `AO_X_PLAY` | `0x4D414F02` | `act_audio.h:10` |
| `AO_X_PAUSE` | `0x4D414F03` | `act_audio.h:11` |
| `AO_X_P32` | `0x4D414F32`, аргумент `0x200` (512) | `act_audio.h:12` / `act_audio.c:76` |
| `AO_X_P33` | `0x4D414F33`, аргумент `8` | `act_audio.h:13` / `act_audio.c:78` |
| `AO_X_QUERY` | `0x4D414F45`, аргумент — `&int` | `act_audio.h:14` / `act_audio.c:93` |
| символы API | `audiout_open/cmd/data/close` через `__asm__`, из `libsound.so` | `act_audio.c:44–47` |
| загрузка библиотеки | `dlopen("libsound.so",1)`, fallback `/mnt/sdisk/libsound.so` | `act_audio.c:56–62` |
| INIT argument | `int p[3] = {2, 44100, 0}` — каналы, частота, 0 | `act_audio.c:73` |
| descriptor | `int d[9]`, 36 байт (`0x24`) | `act_audio.c:100` |
| `d[0]` / `+0x00` | указатель на левый буфер | `act_audio.c:106` |
| `d[1]` / `+0x04` | указатель на правый буфер | `act_audio.c:107` |
| `d[2..5]` / `+0x08..+0x17` | нули, не используются вызывающим кодом | `act_audio.c:104` |
| `d[6]` / `+0x18` | `2` — число каналов | `act_audio.c:108`; `audio_tone_test.c:107` |
| `d[7]` / `+0x1C` | число frames на канал; в тесте 2113 | `act_audio.c:109`; `audio_tone_test.c:19–20` |
| `d[8]` / `+0x20` | `0` | `act_audio.c:110` |
| PCM sample format | `int32`: знаковое расширение S16, без `<<8` | `act_audio.h:22`; `audio_tone_test.c:104` |
| длительность блока | 2113 / 44100 ≈ 47,9 мс; 21 блок ≈ 1 с | `audio_tone_test.c:19–20` |
| DAC volume | `/dev/ada`, `DACIO_SET_VOLUME`, диапазон 0..31 | `act_hal.c:404–416` |
| UI scale | UI 0..10 ↔ DAC 0..31: `(raw*10+15)/31` при преобразовании обратно | `act_hal.c:402, 420` |

[СТАТИКА-ИСТОЧНИК] Descriptor состоит из девяти 32-битных слов. В частности, `+0x20=0`, а не 8. PCM sample преобразуется в `int32` знаковым расширением S16, без сдвига `<<8`. Эти два пункта исправляют прежние ошибочные выводы.

## 2. Последовательность от открытия до первого звука

[СТАТИКА-ИСТОЧНИК] Последовательность из `act_audio.c:56–88`:

```text
dlopen("libsound.so", 1)
  └─ если NULL: dlopen("/mnt/sdisk/libsound.so", 1)
audiout_open()                         → handle
audiout_cmd(handle, AO_X_INIT, p)      → p={2, 44100, 0}
audiout_cmd(handle, AO_X_P32, 0x200)
audiout_cmd(handle, AO_X_P33, 8)
audiout_cmd(handle, AO_X_PLAY, 0)
audiout_data(handle, d[9])             → далее блоки PCM
audiout_close(handle)
dlclose(lib)
```

[СТАТИКА-ИСТОЧНИК] Ненулевой код возврата на этапе INIT/P32/P33/PLAY приводит к закрытию ресурсов и возврату кода ошибки, соответствующего этапу (3/4/5/6). Открытие handle при неудаче возвращает код 2.

## 3. Частота, буфер и режим

[СТАТИКА-ИСТОЧНИК] Инициализатор `act_audio_start()` задаёт стерео (`2`) и фиксированную частоту `44100` в `act_audio.c:73`. Размер параметра P32 равен `0x200` (512), P33 равен 8. Descriptor сообщает число frames на канал; тестовый блок содержит 2113 frames.

[ГИПОТЕЗА] P32=512 и P33=8 могут задавать внутренние параметры буферизации/периодов, но точная семантика по названиям и использованию в caller не доказана. Не следует трактовать 512 как размер пользовательского PCM-блока: тест передаёт 2113 frames.

**AO_CMD_MODE здесь не используется.** В этом HAL-варианте вместо SDK-команды MODE используются `AO_X_P32` и `AO_X_P33`; подменять их на `AO_CMD_MODE=0x414F05` нельзя.

## 4. Launcher: частота ядра и ресемплер

[СТАТИКА-ИСТОЧНИК] `act_hal_audio_open(h, rate, ...)` принимает частоту ядра, а `act_audio_start()` поднимает физический audiout на 44100; ресемплер получает отношение `44100/rate` (`act_hal.c:368–371`).

[ГИПОТЕЗА] В предоставленном описании исходников не подтверждено, что `jlxe_main.c` берёт частоту именно из `info()->audio_rate` и повторно вызывает `info()` после `load()`. Эти две детали требуют прямой проверки соответствующих участков `jlxe_main.c`; не считать их установленными только по факту наличия файла.

## 5. Громкость и mute

[СТАТИКА-ИСТОЧНИК] `act_vol_set()` делает `DACIO_SET_VOLUME` и проверяет значение чтением (`act_hal.c:404–416`). Сам по себе этот путь **не снимает mute**. `audio_tone_test.c:60` отдельно отправляет `DACIO_SET_MUTE, 0`; это снятие mute в тестовой программе.

[СТАТИКА-ИСТОЧНИК] UI-шкала ограничивается диапазоном 0..10 (`act_hal.c:420`), аппаратный DAC использует 0..31. Лог `volume 3 -> -1` указывает, что отрицательное значение возникло до или вне показанного clamp; точное место нужно искать в launcher.

## 6. Почему tone test может вернуть rc=0, но не быть слышимым

Три кандидата:

1. **Mute не снят в эмуляторе.** [СТАТИКА-ИСТОЧНИК] `act_hal_audio_open()` → `act_audio_start()` не снимает DAC mute; тест-тон делает `DACIO_SET_MUTE, 0` (`audio_tone_test.c:60`). [ГИПОТЕЗА] Если DAC остался в mute или громкость равна нулю, успешные коды команд не приведут к слышимому звуку. Это наиболее вероятный кандидат по представленному сравнению.
2. **Частота рассинхронизирована.** [СТАТИКА-ИСТОЧНИК] Физический тракт стартует на 44100, а HAL принимает частоту ядра и использует отношение ресемплера `44100/rate` (`act_hal.c:368–371`). [ГИПОТЕЗА] Ошибка возможна, если фактическая частота потока не соответствует переданной частоте или коэффициенту.
3. **Не загружена `libsound.so`.** [СТАТИКА-ИСТОЧНИК] `act_audio.c:56–62` использует основной путь `libsound.so` и fallback `/mnt/sdisk/libsound.so`. [ГИПОТЕЗА] Если оба пути не доступны на SD-окружении (где библиотека лежит, например, в `/mnt/card`), загрузка может завершиться неудачей. Путь `/mnt/card` в штатном fallback исходником не подтверждён.

Нулевой `rc` у отдельной команды подтверждает только успешный возврат этой команды; он сам по себе не подтверждает слышимый сигнал на выходе DAC.

## 7. Диагностика на консоли

Один прогон `audio_tone_test.app`; лог: `/mnt/card/jellix/audio_tone_test.log`. Проверить:

- `DACIO_GET_VOLUME rc=? value=?`: `rc=-1` — устройство не открылось/не ответило.
- `audio: dlopen(...) -> 0x?`: нулевой handle — библиотека не загружена.
- `cmd INIT/P32/P33/PLAY -> ?`: каждый код должен быть 0.
- `planar block=0 samples_per_channel=2113 rc=0`: первый data-блок принят.

[ГИПОТЕЗА] Если все API-вызовы успешны, а звука нет, проверить mute, уровень DAC, физический усилитель/маршрут вывода и фактическую частоту.

## 8. Готовая инициализация и подача PCM на C

Ниже — вариант по командам X350 HAL, а не по SDK-константам из `sound.h`. Он предполагает 32-битную целевую ABI, как в исходном descriptor `int d[9]`.

```c
#include <stdint.h>
#include <stdlib.h>
#include <dlfcn.h>

/* Команды X350: 0x4D414F00+N, символы из libsound.so. */
#define AO_X_INIT  0x4D414F01u
#define AO_X_PLAY  0x4D414F02u
#define AO_X_PAUSE 0x4D414F03u
#define AO_X_P32   0x4D414F32u
#define AO_X_P33   0x4D414F33u

extern void *audiout_open(void);
extern int   audiout_cmd(void *h, unsigned int cmd, unsigned long arg);
extern int   audiout_data(void *h, void *desc);
extern void  audiout_close(void *h);

typedef struct {
    void *lib;
    void *ao;
    int started;
    int32_t *L;
    int32_t *R;
    int capacity;
} jx_audio;

/* 0 = успех; ненулевое значение = этап ошибки. */
int jx_audio_open(jx_audio *a)
{
    int p[3];

    if (!a)
        return 1;
    a->lib = dlopen("libsound.so", 1);
    if (!a->lib)
        a->lib = dlopen("/mnt/sdisk/libsound.so", 1);
    if (!a->lib)
        return 1;

    a->ao = audiout_open();
    if (!a->ao) {
        dlclose(a->lib);
        a->lib = NULL;
        return 2;
    }

    p[0] = 2;
    p[1] = 44100;
    p[2] = 0;
    if (audiout_cmd(a->ao, AO_X_INIT, (unsigned long)p))
        goto fail_init;
    if (audiout_cmd(a->ao, AO_X_P32, 0x200ul))
        goto fail_p32;
    if (audiout_cmd(a->ao, AO_X_P33, 8ul))
        goto fail_p33;
    if (audiout_cmd(a->ao, AO_X_PLAY, 0ul))
        goto fail_play;

    a->started = 1;
    return 0;

fail_play:
    audiout_close(a->ao);
    a->ao = NULL;
    dlclose(a->lib);
    a->lib = NULL;
    return 6;
fail_p33:
    audiout_close(a->ao);
    a->ao = NULL;
    dlclose(a->lib);
    a->lib = NULL;
    return 5;
fail_p32:
    audiout_close(a->ao);
    a->ao = NULL;
    dlclose(a->lib);
    a->lib = NULL;
    return 4;
fail_init:
    audiout_close(a->ao);
    a->ao = NULL;
    dlclose(a->lib);
    a->lib = NULL;
    return 3;
}

/* stereo interleaved S16 -> planar signed-extended int32. */
int jx_audio_submit(jx_audio *a, const int16_t *stereo, int frames)
{
    int d[9];
    int i;

    if (!a || !a->ao || !stereo || frames <= 0 ||
        frames > a->capacity || !a->L || !a->R)
        return -1;

    for (i = 0; i < frames; ++i) {
        a->L[i] = (int32_t)stereo[2 * i];
        a->R[i] = (int32_t)stereo[2 * i + 1];
    }

    for (i = 0; i < 9; ++i)
        d[i] = 0;
    d[0] = (int)(uintptr_t)a->L;
    d[1] = (int)(uintptr_t)a->R;
    d[6] = 2;
    d[7] = frames;
    d[8] = 0;

    return audiout_data(a->ao, d);
}

void jx_audio_close(jx_audio *a)
{
    if (!a)
        return;
    if (a->ao)
        audiout_close(a->ao);
    if (a->lib)
        dlclose(a->lib);
    a->ao = NULL;
    a->lib = NULL;
    a->started = 0;
}
```

Перед вызовом `jx_audio_submit()` вызывающий код должен выделить `L` и `R` как минимум на `capacity` элементов каждый и задать `capacity`. В этой заготовке не добавлены DAC mute/volume операции: это отдельный интерфейс `/dev/ada`, не команда `audiout_cmd`.

## 9. Не проверено на консоли

Слышимость на реальном X350; точная семантика P32/P33; поведение QUERY; поток при частотах, отличных от 44100; доступность `/dev/ada` и `libsound.so` в конкретном SD-окружении; причина отрицательного volume в launcher. Сборка и прошивка не выполнялись.
