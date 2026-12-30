#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

/* Replace the board headers while keeping sic_eink.h and sic_eink.c. */
#define __SIC_TYPES_H
#define __SIC_4310_H
#define __SIC_USART_H
#define __SIC_FLASH_H
#define __EPD_PERVASIVE_DISPLAYS_H

enum { ROW_COUNT = 176, ROW_BYTES = 33, CHUNK_BYTES = 17 };

/* Geometry of USE_EPD270 from epd_process_v230.c. */
static const struct {
    unsigned horizontal_size;
    unsigned vertical_size;
} COG_parameters[] = { {16, 96}, {25, 96}, {ROW_BYTES, ROW_COUNT} };

static unsigned initialize_count, clean_count, ready_count, power_off_count;
static unsigned scan_count;
static unsigned invalid_blank_scan_count;
static uint16_t first_invalid_blank_scan;
static unsigned scans_per_row[ROW_COUNT];
static uint8_t image[ROW_COUNT][ROW_BYTES];
const unsigned char image_array_270[] = {0};

#define SIC_GPIO_CH2 0
#define SIC_CH2_IO7 0
#define GPIO_Mode_Out_PP_Low_Slow 0
#define GPIO_Init(port, pin, mode) ((void)0)
#define IO7_SET() (++ready_count)

static void EPD_InitDisplay(uint8_t type) { (void)type; ++initialize_count; }
static void EPD_CleanScreen(uint8_t type) { (void)type; ++clean_count; }
static void EPD_PowerOff(uint8_t type) { (void)type; ++power_off_count; }

static void nothing_frame_line_by_line(uint8_t type, uint16_t line)
{
    (void)type;
    if (line >= ROW_COUNT) {
        if (invalid_blank_scan_count == 0) {
            first_invalid_blank_scan = line;
        }
        ++invalid_blank_scan_count;
    }
}

static void EPD_ScanLine(uint8_t type, uint8_t *data, uint8_t line)
{
    (void)type;
    assert(line < ROW_COUNT);
    assert(memcmp(data, image[line], ROW_BYTES) == 0);
    ++scans_per_row[line];
    ++scan_count;
}

static void EPD_display_from_pointer(uint8_t type, uint8_t *previous, uint8_t *next)
{
    (void)type;
    (void)previous;
    (void)next;
}

#include "../Source/src/sic_eink.c"

int main(void)
{
    assert(EINK_HORIZONTAL_SIZE == ROW_BYTES);
    assert(EINK_VERTICAL_SIZE == ROW_COUNT);

    for (unsigned row = 0; row < ROW_COUNT; ++row) {
        for (unsigned column = 0; column < ROW_BYTES; ++column) {
            image[row][column] = (uint8_t)(row + 3 * column);
        }
    }

    EINK_Process(0, image[0], ROW_BYTES - 1);
    assert(scan_count == 0);
    assert(power_off_count == 0);

    EINK_Restart();
    assert(power_off_count == 1 && bCounter == 0 && halfbreak == 1);
    initialize_count = clean_count = power_off_count = 0;
    EINK_Process(0, image[0], ROW_BYTES - 1);

    EINK_Process(0, image[0] + ROW_BYTES - 1, 1);
    assert(scan_count == 1);
    assert(scans_per_row[0] == 1);
    assert(power_off_count == 0);

    uint8_t *frame = (uint8_t *)&image;
    for (unsigned offset = ROW_BYTES; offset < sizeof image;) {
        unsigned remaining = sizeof image - offset;
        uint8_t length = remaining < CHUNK_BYTES ? (uint8_t)remaining : CHUNK_BYTES;
        EINK_Process(0, frame + offset, length);
        offset += length;
        if (offset < sizeof image) {
            assert(power_off_count == 0);
        }
    }

    assert(initialize_count == 1 && clean_count == 1);
    assert(power_off_count == 1 && ready_count == 1);
    for (unsigned row = 0; row < ROW_COUNT; ++row) {
        assert(scans_per_row[row] > 0);
    }

    printf("Image data: %u rows checked, %u scan calls, display powered off once.\n",
           (unsigned)ROW_COUNT, scan_count);
    if (invalid_blank_scan_count != 0) {
        fprintf(stderr, "FAIL: %u blank scans used a row outside 0-%u (first: %u).\n",
                invalid_blank_scan_count, (unsigned)ROW_COUNT - 1,
                (unsigned)first_invalid_blank_scan);
        return 1;
    }
    puts("PASS: all blank scan rows in range.");
    return 0;
}
