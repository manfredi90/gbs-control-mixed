#ifndef DOWNSCALE_INTERLACE_H
#define DOWNSCALE_INTERLACE_H

#include <Arduino.h>

// 15 kHz downscale with interlaced output (480i / 576i).
//
// The downscale preset normally drops every other line of the 480 / 576 line
// frame and outputs 240p / 288p. In interlaced mode the whole frame goes into
// memory and the VDS runs its interlace timing (TV5725 programming guide,
// 9.1.5): the playback fetches the even lines in one field and the odd lines in
// the next, so the output is 480i / 576i at the source frame rate.

// Called from doPostPresetLoadSteps() once the downscale preset is set up and
// before the output timing is measured (autobesthtotal / frame time lock).
// Does nothing unless the downscale preset is loaded and interlaced output is
// wanted (uopt->downscaleInterlaced, or a custom preset saved in that mode).
void applyDownscaleInterlace();

// True while the downscale preset runs with interlaced output.
bool downscaleInterlaceActive();

// Length of one output line in the units of the VDS horizontal positions
// (HS / HB / DIS_HB). Equals VDS_HSYNC_RST, except in interlaced output, where
// VDS_HSYNC_RST counts half lines: use this for every bound on a horizontal
// position, and VDS_HSYNC_RST itself only for the counter.
uint16_t vdsLineHTotal();

// "240p", "288p", "480i" or "576i" for the downscale preset, else nullptr.
const char *downscaleOutputName();

// Test helpers for the serial console (not stored; a reboot restores the
// defaults). Each reapplies the current preset.
void cycleDownscaleInterlaceVariant(); // '&'
void toggleDownscaleInterlaceParity(); // '%'

#endif // DOWNSCALE_INTERLACE_H
