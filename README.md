# device_ayn_odin2thor — OrangeFox/TWRP port attempt for AYN Thor

**Status: shelved.** Evaluation concluded the EvoX-included recovery covers all
real workflows (payload-zip sideload, fastbootd, factory reset) while a custom
recovery cannot flash payload.bin OTA zips regardless, is pinned to one exact
kernel build (every OTA risks breaking it), and has unproven decryption on this
platform even in the best case.

## What this tree contains (valid research if anyone revisits)

Adapted from BigfootACA/device_ayn_odin2 (ayn_sm8550 platform) with:

- Full 136-module load list in the Thor's own `modules.load.recovery` order,
  extracted from the EvoX Android 17 vendor_boot (incl. UFS + USB PHYs)
- Complete decryption service stack extracted from EvoX vendor: keymint,
  gatekeeper, qseecomd + dependency-closed libs, recovery-adapted init rc
  files (nebrassy/sm85xx pattern), vintf manifests
- QTI vibrator service + qcom-hv-haptics for haptic feedback
- Orientation config per the official LineageOS odin2_ack tree: portrait-native
  1080x1920 panel, TW_ROTATION=90, SWAP_XY+FLIP_X touch compensation,
  focaltech bottom-screen touch blacklist, ae96000.dsi.0 backlight node,
  lower DSI panel disabled in init

## Known state

Builds compile through sync and soong bootstrap but fail at theme selection:
the OrangeFox fox_12.1 recovery fork ships only `portrait_hdpi` — the
landscape_hdpi theme referenced by the original config has no ui.xml in the
fork. Last commit switched to portrait_hdpi; the resulting build was not
validated end-to-end and no recovery.img artifact was ever produced or
hardware-tested.
