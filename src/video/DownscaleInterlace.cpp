#include "DownscaleInterlace.h"
#include "../core/Globals.h"
#include "../gbs/GBSController.h"
#include "../video/VideoInput.h"
#include "../web/SerialMirror.h"

// How the VDS counts in interlace mode is only described by formulas in the
// TV5725 programming guide (9.1.5: H total = line / 2, V total = lines per
// field * 2, odd). The default below follows them; the other variants exist
// to try the remaining readings on real hardware from the serial console.
//   0: half-line counters, horizontal positions in full-line units (default)
//   1: half-line counters, horizontal positions in half-line units
//   2: line counters, timing left as in the progressive preset
static uint8_t interlaceVariant = 0;
static const uint8_t interlaceVariantCount = 3;
// 0: V total register = 2 * progressive V total - 2 (even value, as the guide
//    asks for an odd total); 1: one more (odd register value)
static uint8_t interlaceParityOffset = 0;

static bool isDownscalePreset()
{
    return rto->presetID == 0x06 || rto->presetID == 0x16;
}

bool downscaleInterlaceActive()
{
    return isDownscalePreset() && !rto->outModeHdBypass && GBS::VDS_DFIELD_EN::read() == 1;
}

uint16_t vdsLineHTotal()
{
    uint16_t htotal = GBS::VDS_HSYNC_RST::read();
    if (interlaceVariant == 0 && downscaleInterlaceActive()) {
        return htotal * 2;
    }
    return htotal;
}

const char *downscaleOutputName()
{
    if (!isDownscalePreset() || rto->outModeHdBypass) {
        return nullptr;
    }
    const bool pal = (rto->presetID == 0x16);
    if (GBS::VDS_DFIELD_EN::read() == 1) {
        return pal ? "576i" : "480i";
    }
    return pal ? "288p" : "240p";
}

static void convertTimingToInterlaced()
{
    if (interlaceVariant == 2) {
        return; // line counters: the progressive timing stays as it is
    }

    // horizontal: the counter wraps every half line
    const uint16_t htotal = GBS::VDS_HSYNC_RST::read();
    GBS::VDS_HSYNC_RST::write(htotal / 2);
    if (interlaceVariant == 1) {
        GBS::VDS_HS_ST::write(GBS::VDS_HS_ST::read() / 2);
        GBS::VDS_HS_SP::write(GBS::VDS_HS_SP::read() / 2);
        GBS::VDS_HB_ST::write(GBS::VDS_HB_ST::read() / 2);
        GBS::VDS_HB_SP::write(GBS::VDS_HB_SP::read() / 2);
        GBS::VDS_DIS_HB_ST::write(GBS::VDS_DIS_HB_ST::read() / 2);
        GBS::VDS_DIS_HB_SP::write(GBS::VDS_DIS_HB_SP::read() / 2);
    }

    // vertical: counted in half lines, one field per counter period
    const uint16_t vtotal = GBS::VDS_VSYNC_RST::read();
    GBS::VDS_VSYNC_RST::write(vtotal * 2 - 2 + interlaceParityOffset);
    GBS::VDS_VS_ST::write(GBS::VDS_VS_ST::read() * 2);
    GBS::VDS_VS_SP::write(GBS::VDS_VS_SP::read() * 2);
    GBS::VDS_VB_ST::write(GBS::VDS_VB_ST::read() * 2);
    GBS::VDS_VB_SP::write(GBS::VDS_VB_SP::read() * 2);
    GBS::VDS_DIS_VB_ST::write(GBS::VDS_DIS_VB_ST::read() * 2);
    GBS::VDS_DIS_VB_SP::write(GBS::VDS_DIS_VB_SP::read() * 2);
}

void applyDownscaleInterlace()
{
    if (!isDownscalePreset() || rto->outModeHdBypass) {
        return;
    }

    // A custom preset saved in interlaced mode already holds the interlaced
    // VDS timing; for the built-in preset the user option decides.
    const bool loadedInterlaced = (GBS::VDS_DFIELD_EN::read() == 1);
    const bool wanted = rto->isCustomPreset ? loadedInterlaced : (uopt->downscaleInterlaced != 0);
    if (!wanted) {
        return;
    }

    // the whole frame goes into memory: no 1/2 vertical decimation
    GBS::MADPT_VSCALE_DEC_FACTOR::write(0); // 2_31 0..1
    GBS::MADPT_Y_VSCALE_BYPS::write(1);     // 2_02 6
    GBS::MADPT_UV_VSCALE_BYPS::write(1);    // 2_02 7

    // playback fetches the lines of the current output field
    GBS::PB_DB_FIELD_EN::write(1); // 4_2b 4

    if (!loadedInterlaced) {
        convertTimingToInterlaced();
    }
    GBS::VDS_FIELDAB_EN::write(1);  // 3_00 1 ABAB: the fields alternate
    GBS::VDS_FREERUN_FID::write(1); // 3_1a 5 field index made by the VDS (progressive sources have none)
    GBS::VDS_DFIELD_EN::write(1);   // 3_00 2 interlaced output timing

    SerialM.print(F("downscale: interlaced output "));
    SerialM.print(downscaleOutputName());
    SerialM.print(F(" (variant "));
    SerialM.print(interlaceVariant);
    SerialM.print(F(", parity "));
    SerialM.print(interlaceParityOffset);
    SerialM.print(F(") HT "));
    SerialM.print(GBS::VDS_HSYNC_RST::read());
    SerialM.print(F(" VT "));
    SerialM.println(GBS::VDS_VSYNC_RST::read());
}

static void reapplyCurrentPreset()
{
    uint8_t videoMode = getVideoMode();
    if (videoMode == 0 && GBS::STATUS_SYNC_PROC_HSACT::read()) {
        videoMode = rto->videoStandardInput; // last known good
    }
    applyPresets(videoMode);
}

void cycleDownscaleInterlaceVariant()
{
    interlaceVariant = (interlaceVariant + 1) % interlaceVariantCount;
    SerialM.print(F("downscale interlace variant: "));
    SerialM.println(interlaceVariant);
    if (isDownscalePreset() && uopt->downscaleInterlaced) {
        reapplyCurrentPreset();
    }
}

void toggleDownscaleInterlaceParity()
{
    interlaceParityOffset ^= 1;
    SerialM.print(F("downscale interlace parity: "));
    SerialM.println(interlaceParityOffset);
    if (isDownscalePreset() && uopt->downscaleInterlaced) {
        reapplyCurrentPreset();
    }
}
