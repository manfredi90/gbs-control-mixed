<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <title>GBS-Control</title>
    <link rel="manifest" href="${manifest}" />
    <style>
      ${styles}
    </style>
    <meta name="apple-mobile-web-app-capable" content="yes" />
    <link rel="icon" type="image/png" href="${favicon}" />
    <link rel="apple-touch-icon" href="${icon1024}" />
    <meta name="apple-mobile-web-app-status-bar-style" content="black" />
    <meta
      name="viewport"
      content="viewport-fit=cover, user-scalable=no, width=device-width, initial-scale=1, maximum-scale=1"
    />
  </head>
  <body tabindex="0" class="gbs-help-hide gbs-output-hide">
    <div class="gbs-container">
      <div class="gbs-menu">
        <svg
          version="1.0"
          xmlns="http://www.w3.org/2000/svg"
          viewBox="0,0,284,99"
          class="gbs-menu__logo"
        >
          <path
            fill-rule="evenodd"
            clip-rule="evenodd"
            fill="#010101"
            d="M283.465 97.986H0V0h283.465v97.986z"
          />
          <path
            fill-rule="evenodd"
            clip-rule="evenodd"
            fill="#00c0fb"
            d="M270.062 75.08V60.242h-17.04v10.079c0 2.604-2.67 5.02-5.075 5.02h-20.529c-4.983 0-5.43-4.23-5.43-8.298v-37.93c0-2.668 1.938-4.863 4.88-4.863h20.995c2.684 0 5.158 1.492 5.158 4.482V38.86h17.04V27.63c0-7.867-4.26-15.923-13.039-15.923H221.19c-7.309 0-15.604 4.235-15.604 12.652v50.387c0 6.508 4.883 13.068 12.42 13.068h38.47c6.606 0 13.587-5.803 13.587-12.734zM190.488 5.562H6.617L6.585 91.91h183.91l-.007-86.348z"
          />
          <text
            transform="translate(12.157 81.95)"
            fill="#010101"
            font-family="'AmsiPro-BoldItalic'"
            font-size="92.721"
            letter-spacing="-9"
          >
            GBS
          </text>
          <g>
            <path
              fill-rule="evenodd"
              clip-rule="evenodd"
              fill="#010101"
              d="M586.93 97.986H303.464V0h283.464v97.986z"
            />
            <path
              fill-rule="evenodd"
              clip-rule="evenodd"
              fill="#FFF"
              d="M573.526 75.08V60.242h-17.04v10.079c0 2.604-2.669 5.02-5.075 5.02h-20.528c-4.984 0-5.43-4.23-5.43-8.298v-37.93c0-2.668 1.937-4.863 4.88-4.863h20.995c2.683 0 5.157 1.492 5.157 4.482V38.86h17.04V27.63c0-7.867-4.26-15.923-13.038-15.923h-35.833c-7.31 0-15.605 4.235-15.605 12.652v50.387c0 6.508 4.884 13.068 12.42 13.068h38.471c6.606 0 13.586-5.803 13.586-12.734zM493.953 5.562H310.08l-.032 86.348h183.91l-.006-86.348z"
            />
            <text
              transform="translate(315.621 81.95)"
              fill="#010101"
              font-family="'AmsiPro-BoldItalic'"
              font-size="92.721"
              letter-spacing="-9"
            >
              GBS
            </text>
          </g>
        </svg>
        <button
          gbs-section="presets"
          class="gbs-button gbs-button__menu gbs-icon"
          active
        >
          input
        </button>
        <button
          gbs-section="control"
          class="gbs-button gbs-button__menu gbs-icon"
        >
          control_camera
        </button>
        <button
          gbs-section="filters"
          class="gbs-button gbs-button__menu gbs-icon"
        >
          blur_on
        </button>
        <button
          gbs-section="preferences"
          class="gbs-button gbs-button__menu gbs-icon"
        >
          tune
        </button>
        <button
          gbs-section="developer"
          class="gbs-button gbs-button__menu gbs-icon"
          hidden
        >
          developer_mode
        </button>
        <button
          gbs-section="system"
          class="gbs-button gbs-button__menu gbs-icon"
        >
          bolt
        </button>
      </div>
      <div class="gbs-scroll">
        <section name="presets">
          <fieldset class="gbs-fieldset" style="padding: 8px 2px">
            <legend class="gbs-fieldset__legend gbs-fieldset__legend--help">
              <div class="gbs-icon">aspect_ratio</div>
              <div data-i18n="legend_resolution">Auflösung</div>
            </legend>
            <!-- prettier-ignore -->
            <ul class="gbs-help">
              <li data-i18n="help_res_1">Wählt eine Ausgabeauflösung aus diesen Voreinstellungen.</li>
              <li data-i18n="help_res_2">Die Auswahl wird zusätzlich für den Start verwendet. Für NTSC-Quellen wird 1280x960 empfohlen, für PAL 1280x1024.
              </li>
              <li data-i18n="help_res_3">Über die Option "Passende Presets" in den Einstellungen kann automatisch zwischen beiden umgeschaltet werden.
              </li>
              <li data-i18n="help_res_4">Die Auswahl einer Auflösung macht sie außerdem zum neuen Start-Preset.</li>
              <li data-i18n="help_res_5">240p und 480i verkleinern auf 15 kHz für Röhrenfernseher (PAL-Quellen: 288p und 576i). 480i ist experimentell.</li>
            </ul>
            <div class="gbs-resolution">
              <button
                class="gbs-button gbs-button__resolution"
                gbs-message="s"
                gbs-message-type="user"
                gbs-click="normal"
                gbs-element-ref="button1920x1080"
                gbs-role="preset"
              >
                1920 <span>x1080</span>
              </button>
              <button
                class="gbs-button gbs-button__resolution"
                gbs-message="W"
                gbs-message-type="user"
                gbs-click="normal"
                gbs-element-ref="button1080p43"
                gbs-role="preset"
              >
                1080 <span>4:3</span>
              </button>
              <button
                class="gbs-button gbs-button__resolution"
                gbs-message="p"
                gbs-message-type="user"
                gbs-click="normal"
                gbs-element-ref="button1280x1024"
                gbs-role="preset"
              >
                1280 <span>x1024</span>
              </button>
              <button
                class="gbs-button gbs-button__resolution"
                gbs-message="f"
                gbs-message-type="user"
                gbs-click="normal"
                gbs-element-ref="button1280x960"
                gbs-role="preset"
              >
                1280 <span>x960</span>
              </button>
              <button
                class="gbs-button gbs-button__resolution"
                gbs-message="g"
                gbs-message-type="user"
                gbs-click="normal"
                gbs-element-ref="button1280x720"
                gbs-role="preset"
              >
                1280 <span>x720</span>
              </button>
              <button
                class="gbs-button gbs-button__resolution"
                gbs-message="G"
                gbs-message-type="user"
                gbs-click="normal"
                gbs-element-ref="button1024x768"
                gbs-role="preset"
              >
                1024 <span>x768</span>
              </button>
              <button
                class="gbs-button gbs-button__resolution"
                gbs-message="h"
                gbs-message-type="user"
                gbs-click="normal"
                gbs-element-ref="button720x480"
                gbs-role="preset"
              >
                480p 576p
              </button>
              <button
                gbs-message="L"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button gbs-button__resolution gbs-button__resolution--center gbs-button__secondary"
                gbs-element-ref="button15kHzScaleDown"
                gbs-role="preset"
              >
                <div class="gbs-icon">tv</div>
                <div>240p</div>
              </button>
              <button
                gbs-message="K"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button gbs-button__resolution gbs-button__resolution--center gbs-button__secondary"
                gbs-element-ref="button15kHzScaleDownInterlaced"
                gbs-role="preset"
              >
                <div class="gbs-icon">tv</div>
                <div>480i</div>
              </button>
              <button
                gbs-message="K"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__resolution gbs-button__resolution--center gbs-button__secondary"
                gbs-element-ref="buttonSourcePassThrough"
                gbs-role="preset"
              >
                <div class="gbs-icon">swap_calls</div>
                <div class="gbs-button__resolution--pass-through" data-i18n="btn_passthrough">
                  Durchleitung
                </div>
              </button>
            </div>
          </fieldset>
          <fieldset class="gbs-fieldset presets">
            <legend class="gbs-fieldset__legend gbs-fieldset__legend--help">
              <div class="gbs-icon">input</div>
              <div>Presets</div>
            </legend>
            <!-- prettier-ignore -->
            <ul class="gbs-help">
              <li data-i18n="help_presets_1">Um eigene Anpassungen zu speichern: zuerst einen Slot für das neue Preset auswählen, dann in diesem Slot speichern oder daraus laden.</li>
              <li data-i18n="help_presets_2">Die Auswahl eines Slots macht ihn außerdem zum neuen Start-Preset.</li>
            </ul>
            <div class="gbs-presets" gbs-slot-html></div>
            <div class="gbs-flex">
              <button
                class="gbs-button gbs-button__control-action"
                active
                gbs-element-ref="buttonLoadCustomPreset"
                gbs-role="preset"
                onclick="loadPreset()"
              >
                <div class="gbs-icon">play_arrow</div>
                <div data-i18n="btn_preset_load">Preset laden</div>
              </button>
              <button
                class="gbs-button gbs-button__control-action gbs-button__secondary"
                onclick="savePreset()"
                active
              >
                <div class="gbs-icon">add_circle_outline</div>
                <div data-i18n="btn_preset_save">Preset speichern</div>
              </button>
              <button
              class="gbs-button gbs-button__control-action gbs-button__secondary"
              onclick="removePreset()"
              active
            >
              <div class="gbs-icon">highlight_remove</div>
              <div data-i18n="btn_preset_delete">Preset löschen</div>
            </button>
            </div>
          </fieldset>
        </section>

        <section name="control" hidden>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend gbs-fieldset__legend--help">
              <div class="gbs-icon">wb_sunny</div>
              <div data-i18n="legend_adc_gain">ADC-Verstärkung (Helligkeit)</div>
            </legend>
            <!-- prettier-ignore -->
            <ul class="gbs-help">
              <li data-i18n="help_adc_1">Gain +/- passt die Verstärkung für das aktuell geladene Preset an.</li>
              <li data-i18n="help_adc_2">Auto-Gain erhöht die Verstärkung, sodass helle Bereiche als Weiß dargestellt werden, und verringert sie wieder, sobald ein Clipping erkannt wird. Zum Kalibrieren einige Sekunden auf ein weißes Bild richten.</li>
            </ul>
            <div class="gbs-flex gbs-margin__bottom--16">
              <button
                gbs-message="o"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">remove_circle_outline</div>
                <div data-i18n="btn_gain">Verstärkung</div>
              </button>
              <button
                gbs-message="n"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">add_circle_outline</div>
                <div data-i18n="btn_gain">Verstärkung</div>
              </button>
              <button
                gbs-message="T"
                gbs-message-type="action"
                gbs-click="normal"
                gbs-toggle="adcAutoGain"
                class="gbs-button gbs-button__control gbs-button__secondary"
              >
                <div class="gbs-icon">brightness_auto</div>
                <div>Auto-Gain</div>
              </button>
            </div>
          </fieldset>
          <fieldset class="gbs-fieldset gbs-controls">
            <legend class="gbs-fieldset__legend">
              <div class="gbs-icon">control_camera</div>
              <div data-i18n="legend_image_control">Bildsteuerung</div>
            </legend>
            <div class="gbs-flex">
              <button
                class="gbs-button gbs-button__control gbs-icon gbs-button__secondary"
                gbs-control-key="left"
              >
                keyboard_arrow_left
              </button>
              <button
                class="gbs-button gbs-button__control gbs-icon gbs-button__secondary"
                gbs-control-key="up"
              >
                keyboard_arrow_up
              </button>
              <button
                class="gbs-button gbs-button__control gbs-icon gbs-button__secondary"
                gbs-control-key="right"
              >
                keyboard_arrow_right
              </button>
            </div>
            <div class="gbs-flex gbs-margin__bottom--16">
              <button class="gbs-button gbs-button__control gbs-icon" disabled>
                south_west
              </button>
              <button
                class="gbs-button gbs-button__control gbs-icon gbs-button__secondary"
                gbs-control-key="down"
              >
                keyboard_arrow_down
              </button>
              <button class="gbs-button gbs-button__control gbs-icon" disabled>
                south_east
              </button>
            </div>
            <div class="gbs-flex">
              <button
                class="gbs-button gbs-button__control"
                gbs-control-target="move"
                active
              >
                <div class="gbs-icon">open_with</div>
                <div data-i18n="btn_move">Verschieben</div>
              </button>
              <button
                class="gbs-button gbs-button__control"
                gbs-control-target="scale"
              >
                <div class="gbs-icon">zoom_out_map</div>
                <div data-i18n="btn_scale">Skalieren</div>
              </button>
              <button
                class="gbs-button gbs-button__control"
                gbs-control-target="borders"
              >
                <div class="gbs-icon">crop_free</div>
                <div data-i18n="btn_borders">Rahmen</div>
              </button>
            </div>
          </fieldset>
          <fieldset class="gbs-fieldset gbs-controls__desktop">
            <legend class="gbs-fieldset__legend">
              <div class="gbs-icon">control_camera</div>
              <div data-i18n="legend_image_control">Bildsteuerung</div>
            </legend>
            <div class="gbs-flex">
              <button
                gbs-message="7"
                gbs-message-type="action"
                gbs-click="repeat"
                class="gbs-button gbs-button__control gbs-icon gbs-button__secondary"
              >
                keyboard_arrow_left
              </button>
              <button
                gbs-message="*"
                gbs-message-type="action"
                gbs-click="repeat"
                class="gbs-button gbs-button__control gbs-icon gbs-button__secondary"
              >
                keyboard_arrow_up
              </button>
              <button
                gbs-message="6"
                gbs-message-type="action"
                gbs-click="repeat"
                class="gbs-button gbs-button__control gbs-icon gbs-button__secondary"
              >
                keyboard_arrow_right
              </button>
            </div>
            <div class="gbs-flex gbs-margin__bottom--16">
              <button class="gbs-button gbs-button__control" active>
                <div class="gbs-icon">open_with</div>
                <div data-i18n="btn_move">Verschieben</div>
              </button>
              <button
                gbs-message="/"
                gbs-message-type="action"
                gbs-click="repeat"
                class="gbs-button gbs-button__control gbs-icon gbs-button__secondary"
              >
                keyboard_arrow_down
              </button>
              <button class="gbs-button gbs-button__control gbs-icon" disabled>
                south_east
              </button>
            </div>

            <div class="gbs-flex">
              <button
                gbs-message="h"
                gbs-message-type="action"
                gbs-click="repeat"
                class="gbs-button gbs-button__control gbs-icon gbs-button__secondary"
              >
                keyboard_arrow_left
              </button>
              <button
                gbs-message="4"
                gbs-message-type="action"
                gbs-click="repeat"
                class="gbs-button gbs-button__control gbs-icon gbs-button__secondary"
              >
                keyboard_arrow_up
              </button>
              <button
                gbs-message="z"
                gbs-message-type="action"
                gbs-click="repeat"
                class="gbs-button gbs-button__control gbs-icon gbs-button__secondary"
              >
                keyboard_arrow_right
              </button>
            </div>

            <div class="gbs-flex gbs-margin__bottom--16">
              <button class="gbs-button gbs-button__control" active>
                <div class="gbs-icon">zoom_out_map</div>
                <div data-i18n="btn_scale">Skalieren</div>
              </button>
              <button
                gbs-message="5"
                gbs-message-type="action"
                gbs-click="repeat"
                class="gbs-button gbs-button__control gbs-icon gbs-button__secondary"
              >
                keyboard_arrow_down
              </button>
              <button class="gbs-button gbs-button__control gbs-icon" disabled>
                south_east
              </button>
            </div>
            <div class="gbs-flex">
              <button
                gbs-message="B"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control gbs-icon gbs-button__secondary"
              >
                keyboard_arrow_left
              </button>
              <button
                gbs-message="C"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control gbs-icon gbs-button__secondary"
              >
                keyboard_arrow_up
              </button>
              <button
                gbs-message="A"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control gbs-icon gbs-button__secondary"
              >
                keyboard_arrow_right
              </button>
            </div>

            <div class="gbs-flex gbs-margin__bottom--16">
              <button
                class="gbs-button gbs-button__control"
                gbs-control-target="borders"
                active
              >
                <div class="gbs-icon">crop_free</div>
                <div data-i18n="btn_borders">Rahmen</div>
              </button>
              <button
                gbs-message="D"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control gbs-icon gbs-button__secondary"
              >
                keyboard_arrow_down
              </button>
              <button class="gbs-button gbs-button__control gbs-icon" disabled>
                south_east
              </button>
            </div>
          </fieldset>

          <!-- <fieldset class="gbs-fieldset controls-desktop">
            <legend class="gbs-fieldset__legend">
              <div class="gbs-icon">control_camera</div>
              <div>Bildsteuerung</div>
            </legend>
            <div class="">
              <button active class="gbs-button direction">
                <div class="gbs-icon">open_with</div>
                <div>Verschieben</div>
              </button>
              <div class="keyboard">
                <div>
                  <button
                    gbs-message="7"
                    gbs-message-type="action"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_left
                  </button>
                  <button
                    gbs-message="*"
                    gbs-message-type="action"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_up
                  </button>
                  <button
                    gbs-message="6"
                    gbs-message-type="action"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_right
                  </button>
                </div>

                <div class="gbs-margin__bottom--16">
                  <button class="gbs-button gbs-icon" disabled>
                    south_west
                  </button>
                  <button
                    gbs-message="/"
                    gbs-message-type="action"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_down
                  </button>
                  <button class="gbs-button gbs-icon" disabled>
                    south_east
                  </button>
                </div>
              </div>
            </div>
            <div class="">
              <button class="gbs-button direction" active>
                <div class="gbs-icon">zoom_out_map</div>
                <div>Skalieren</div>
              </button>
              <div class="keyboard">
                <div>
                  <button
                    gbs-message="h"
                    gbs-message-type="action"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_left
                  </button>
                  <button
                    gbs-message="4"
                    gbs-message-type="action"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_up
                  </button>
                  <button
                    gbs-message="z"
                    gbs-message-type="action"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_right
                  </button>
                </div>

                <div class="gbs-margin__bottom--16">
                  <button class="gbs-button gbs-icon" disabled>
                    south_west
                  </button>
                  <button
                    gbs-message="5"
                    gbs-message-type="action"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_down
                  </button>
                  <button class="gbs-button gbs-icon" disabled>
                    south_east
                  </button>
                </div>
              </div>
            </div>
            <div class="">
              <button class="gbs-button direction" active>
                <div class="gbs-icon">crop_free</div>
                <div>Rahmen</div>
              </button>
              <div class="keyboard">
                <div>
                  <button
                    gbs-message="B"
                    gbs-message-type="user"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_left
                  </button>
                  <button
                    gbs-message="C"
                    gbs-message-type="user"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_up
                  </button>
                  <button
                    gbs-message="A"
                    gbs-message-type="user"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_right
                  </button>
                </div>

                <div class="gbs-margin__bottom--16">
                  <button class="gbs-button gbs-icon" disabled>
                    south_west
                  </button>
                  <button
                    gbs-message="D"
                    gbs-message-type="user"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_down
                  </button>
                  <button class="gbs-button gbs-icon" disabled>
                    south_east
                  </button>
                </div>
              </div>
            </div>
          </fieldset> -->
        </section>

        <section name="filters" hidden>
          <fieldset class="gbs-fieldset filters">
            <legend class="gbs-fieldset__legend gbs-fieldset__legend--help">
              <div class="gbs-icon">blur_on</div>
              <div>Filter</div>
            </legend>
            <div class="gbs-margin__bottom--16">
              <div class="gbs-flex gbs-margin__bottom--16">
                <button
                  gbs-message="7"
                  gbs-message-type="user"
                  gbs-click="normal"
                  gbs-toggle="scanlines"
                  class="gbs-button gbs-button__control gbs-button__secondary"
                >
                  <div class="gbs-icon">gradient</div>
                  <div>Scanlines</div>
                </button>
                <button
                  gbs-message="m"
                  gbs-message-type="user"
                  gbs-click="normal"
                  gbs-toggle="vdsLineFilter"
                  class="gbs-button gbs-button__control gbs-button__secondary"
                >
                  <div class="gbs-icon">power_input</div>
                  <div data-i18n="btn_linefilter">Linienfilter</div>
                </button>
              </div>
              <ul class="gbs-help">
                <!-- prettier-ignore -->
                <li data-i18n="help_filters_1">Scanlines funktionieren nur bei 240p-Quellen oder bei 480i mit Bob-Deinterlacing.</li>
                <li data-i18n="help_filters_2">Der Linienfilter beseitigt blockartige Pixelartefakte beim Hochskalieren über 480p hinaus und wird empfohlen.</li>
                <li data-i18n="help_scanline_strength">Scanline-Intensität: 0x00 (größte Linien) bis 0x7C (feinste Linien), in feinen 0x04-Schritten nahezu stufenlos. + macht die Linien stärker (Wert runter), − schwächer (Wert rauf). − auf der schwächsten Stufe schaltet die Scanlines aus (leerer Balken), + von „Aus“ schaltet sie wieder ein. „Custom“ steht über dem Balken, wenn der Wert keiner Vorgabe entspricht. Die Einstellung wird mit dem Preset gespeichert.</li>
              </ul>
              <div class="gbs-flex gbs-stepper__row-flex gbs-margin__bottom--16">
                <div class="gbs-stepper" gbs-stepper="scanlineStrength">
                  <div class="gbs-stepper__row">
                    <button class="gbs-button gbs-stepper__btn" gbs-stepper-dec type="button" data-i18n-attr="title:step_weaker" title="−">
                      <div class="gbs-icon">remove_circle_outline</div>
                    </button>
                    <div class="gbs-stepper__mid">
                      <div class="gbs-stepper__label" gbs-stepper-label>Mittel</div>
                      <div class="gbs-stepper__bar" gbs-stepper-bar role="progressbar" aria-valuemin="0" aria-valuemax="124">
                        <div class="gbs-stepper__bar-fill" gbs-stepper-bar-fill></div>
                      </div>
                    </div>
                    <button class="gbs-button gbs-stepper__btn" gbs-stepper-inc type="button" data-i18n-attr="title:step_stronger" title="+">
                      <div class="gbs-icon">add_circle_outline</div>
                    </button>
                  </div>
                  <div class="gbs-stepper__presets">
                    <button class="gbs-button gbs-stepper__preset" gbs-stepper-preset="0x70" type="button">
                      <div data-i18n="preset_light">Leicht</div>
                    </button>
                    <button class="gbs-button gbs-stepper__preset" gbs-stepper-preset="0x48" type="button">
                      <div data-i18n="preset_medium">Mittel</div>
                    </button>
                    <button class="gbs-button gbs-stepper__preset" gbs-stepper-preset="0x20" type="button">
                      <div data-i18n="preset_strong">Stark</div>
                    </button>
                  </div>
                </div>
              </div>
              <div class="gbs-flex gbs-margin__bottom--16">
                <button
                  gbs-message="f"
                  gbs-message-type="action"
                  gbs-click="normal"
                  gbs-toggle="peaking"
                  class="gbs-button gbs-button__control gbs-button__secondary"
                >
                  <div class="gbs-icon">blur_linear</div>
                  <div data-i18n="btn_peaking">Kantenanhebung</div>
                </button>
                <button
                  gbs-message="V"
                  gbs-message-type="action"
                  gbs-click="normal"
                  gbs-toggle="step"
                  class="gbs-button gbs-button__control gbs-button__secondary"
                >
                  <div class="gbs-icon">grain</div>
                  <div data-i18n="btn_step">Sprungantwort</div>
                </button>
              </div>
              <ul class="gbs-help">
                <!-- prettier-ignore -->
                <li data-i18n="help_peaking_1">Kantenanhebung erhöht den Kontrast an horizontalen Helligkeitssprüngen und wird empfohlen.</li>
                <li data-i18n="help_sharpness">Schärfe-Regler: 0 bis 32 (0 = Weich/aus, 22 = Normal, 32 = Stark); + und − in Einzelschritten, der Balken zeigt die Stärke, „Custom“ steht über dem Balken, wenn von Hand verstellt.</li>
                <li data-i18n="help_peaking_3">Sprungantwort erhöht die Schärfe an horizontalen Farbsprüngen und wird empfohlen.</li>
              </ul>
              <div class="gbs-flex gbs-stepper__row-flex">
                <div class="gbs-stepper" gbs-stepper="sharpness">
                  <div class="gbs-stepper__row">
                    <button class="gbs-button gbs-stepper__btn" gbs-stepper-dec type="button" data-i18n-attr="title:step_weaker" title="−">
                      <div class="gbs-icon">remove_circle_outline</div>
                    </button>
                    <div class="gbs-stepper__mid">
                      <div class="gbs-stepper__label" gbs-stepper-label>Normal</div>
                      <div class="gbs-stepper__bar" gbs-stepper-bar role="progressbar" aria-valuemin="0" aria-valuemax="32">
                        <div class="gbs-stepper__bar-fill" gbs-stepper-bar-fill></div>
                      </div>
                    </div>
                    <button class="gbs-button gbs-stepper__btn" gbs-stepper-inc type="button" data-i18n-attr="title:step_stronger" title="+">
                      <div class="gbs-icon">add_circle_outline</div>
                    </button>
                  </div>
                  <div class="gbs-stepper__presets">
                    <button class="gbs-button gbs-stepper__preset" gbs-stepper-preset="0" type="button">
                      <div data-i18n="preset_soft">Weich</div>
                    </button>
                    <button class="gbs-button gbs-stepper__preset" gbs-stepper-preset="22" type="button">
                      <div data-i18n="preset_normal">Normal</div>
                    </button>
                    <button class="gbs-button gbs-stepper__preset" gbs-stepper-preset="32" type="button">
                      <div data-i18n="preset_sharp">Stark</div>
                    </button>
                  </div>
                </div>
              </div>
            </div>
          </fieldset>
          <fieldset class="gbs-fieldset filters">
            <legend class="gbs-fieldset__legend gbs-fieldset__legend--help">
              <div class="gbs-icon">wb_sunny</div>
              <div data-i18n="legend_color">Farbkorrektur</div>
            </legend>
            <div class="gbs-flex">
              <button
                gbs-message="Z"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">add_circle_outline</div>
                <div data-i18n="btn_brightness">Helligkeit</div>
              </button>
              <button
                gbs-message="T"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">remove_circle_outline</div>
                <div data-i18n="btn_brightness">Helligkeit</div>
              </button>
            </div>
            <div class="gbs-flex">
              <button
                gbs-message="N"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">add_circle_outline</div>
                <div data-i18n="btn_contrast">Kontrast</div>
              </button>
              <button
                gbs-message="M"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">remove_circle_outline</div>
                <div data-i18n="btn_contrast">Kontrast</div>
              </button>
            </div>
            <div class="gbs-flex">
              <button
                gbs-message="Q"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">add_circle_outline</div>
                <div>Pb/U gain</div>
              </button>
              <button
                gbs-message="H"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">remove_circle_outline</div>
                <div>Pb/U gain</div>
              </button>
            </div>
            <div class="gbs-flex">
              <button
                gbs-message="P"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
                >
                <div class="gbs-icon">add_circle_outline</div>
                <div>Pr/V gain</div>
              </button>
              <button
                gbs-message="S"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
                >
                <div class="gbs-icon">remove_circle_outline</div>
                <div>Pr/V gain</div>
              </button>
            </div>
            <div class="gbs-flex">
              <button
                gbs-message="O"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
              <div class="gbs-icon">info</div>
              <div>Info</div>
              </button>
              <button
                gbs-message="U"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">settings_backup_restore</div>
                <div data-i18n="btn_default">Standard</div>
              </button>
            </div>
            <ul class="gbs-help">
              <!-- prettier-ignore -->
              <li data-i18n="help_color_1">Pb/U gain - ändert die Blau-Verstärkung.</li>
              <li data-i18n="help_color_2">Pr/V gain - ändert die Rot-Verstärkung.</li>
            </ul>
          </fieldset>
        </section>

        <section name="preferences" hidden>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend gbs-fieldset__legend--help">
              <div class="gbs-icon">tune</div>
              <div data-i18n="legend_settings">Einstellungen</div>
            </legend>
            <table class="gbs-preferences">
              <tr>
                <td>
                  <span data-i18n="pref_matched">Passende Presets</span>
                  <ul class="gbs-help">
                    <!-- prettier-ignore -->
                    <li data-i18n="help_matched">Wenn aktiviert, wird standardmäßig 1280x960 für NTSC 60 und 1280x1024 für PAL 50 verwendet (gilt nicht für 720p-/1080p-Presets).</li>
                  </ul>
                </td>
                <td
                  gbs-message="Z"
                  gbs-message-type="action"
                  gbs-click="normal"
                  class="gbs-icon"
                  gbs-toggle-switch="matched"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td>
                  <span data-i18n="pref_fullheight">Volle Höhe</span>
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li data-i18n="help_fullheight_1">Manche Presets nutzen standardmäßig nicht die gesamte vertikale Ausgabeauflösung, wodurch einige Zeilen schwarz bleiben.</li>
                    <li data-i18n="help_fullheight_2">Mit aktivierter Full-Height-Option skalieren diese Presets stattdessen so, dass mehr Bildschirmhöhe ausgefüllt wird.</li>
                    <li data-i18n="help_fullheight_3">(Betrifft derzeit nur 1920 x 1080)</li>
                  </ul>
                </td>
                <td
                  gbs-message="v"
                  gbs-message-type="user"
                  gbs-click="normal"
                  class="gbs-icon"
                  gbs-toggle-switch="fullHeight"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td>
                  <span data-i18n="pref_reverse_encoder">OLED-Menü-Drehregler umkehren</span>
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li data-i18n="help_reverse_1">Manche Geräte (z. B. ODV-GBS-C) benötigen diese Option aktiviert, damit eine Drehung im Uhrzeigersinn im OLED-Menü nach unten bewegt.</li>
                    <li data-i18n="help_reverse_2">Die Einstellung wird auf dem Gerät gespeichert und bleibt über Firmware-Updates hinweg erhalten.</li>
                  </ul>
                </td>
                <td
                  gbs-message="R"
                  gbs-message-type="user"
                  gbs-click="normal"
                  class="gbs-icon"
                  gbs-toggle-switch="reverseRotaryEncoderForOledMenu"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td>
                  <span data-i18n="pref_scaling">Niedrige Auflösung: Hochskalieren verwenden</span>
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li data-i18n="help_scaling_1">VGA-Eingang mit niedriger Auflösung: Durchreichen oder Hochskalieren</li>
                    <li data-i18n="help_scaling_2">Quellen mit niedriger Auflösung können entweder direkt durchgereicht oder hochskaliert werden.</li>
                    <li data-i18n="help_scaling_3">Beim Hochskalieren kann es zu kleineren Rand-/Skalierungsproblemen kommen, dafür ist die Kompatibilität mit Displays besser.</li>
                    <li data-i18n="help_scaling_4">Außerdem werden andere Bildwiederholraten als 60 Hz bisher nicht gut unterstützt.</li>
                    <li data-i18n="help_scaling_5">Als "niedrige Auflösung" gilt derzeit alles bis einschließlich 640x480 (525 aktive Zeilen).</li>
                  </ul>
                </td>
                <td
                  gbs-message="x"
                  gbs-message-type="user"
                  gbs-click="normal"
                  class="gbs-icon"
                  gbs-toggle-switch="preferScalingRgbhv"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td>
                  <span data-i18n="pref_output_mode">Ausgabe RGBHV/Component</span>
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li data-i18n="help_output_1">Der Standard-Ausgabemodus ist RGBHV, geeignet für VGA-Kabel oder HDMI-Konverter.</li>
                    <li data-i18n="help_output_2">Es kann auch ein experimenteller YPbPr-Modus gewählt werden. Die Kompatibilität ist noch lückenhaft.</li>
                  </ul>
                </td>
                <td
                  gbs-message="L"
                  gbs-message-type="action"
                  gbs-click="normal"
                  class="gbs-icon"
                  gbs-toggle-switch="wantOutputComponent"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td>
                  <span data-i18n="pref_pal60">Ausgabe-Bildrate: PAL 50 Hz auf 60 Hz erzwingen</span>
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li data-i18n="help_pal60_1">Wenn der Fernseher keine 50-Hz-Quellen unterstützt (Anzeige "unbekanntes Format", egal welches Preset), kann diese Option helfen.
                    </li>
                    <li data-i18n="help_pal60_2">Die Bildrate wird dadurch weniger flüssig. Neustart erforderlich.</li>
                  </ul>
                </td>
                <td
                  gbs-message="0"
                  gbs-message-type="user"
                  gbs-click="normal"
                  class="gbs-icon"
                  gbs-toggle-switch="palForce60"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td>
                  <span data-i18n="pref_extclock">Externen Taktgenerator deaktivieren</span>
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li data-i18n="help_extclock_1">Standardmäßig ist der externe Taktgenerator aktiviert, wenn er installiert ist.</li>
                    <li data-i18n="help_extclock_2">Bei Problemen mit anderen Optionen, z. B. "PAL 50 Hz auf 60 Hz erzwingen", kann er deaktiviert werden.
                    Neustart erforderlich.</li>
                  </ul>
                </td>
                <td
                  gbs-message="X"
                  gbs-message-type="user"
                  gbs-click="normal"
                  class="gbs-icon"
                  gbs-toggle-switch="disableExternalClockGenerator"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td>
                  <span data-i18n="pref_adc_cal">ADC-Kalibrierung</span>
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li data-i18n="help_adc_cal_1">Gbscontrol kalibriert die ADC-Offsets beim Start.</li>
                    <li data-i18n="help_adc_cal_2">Bei Problemen mit Farbverschiebungen diese Funktion versuchsweise deaktivieren.</li>
                  </ul>
                </td>
                <td
                  gbs-message="w"
                  gbs-message-type="user"
                  gbs-click="normal"
                  class="gbs-icon"
                  gbs-toggle-switch="enableCalibrationADC"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td colspan="2" class="gbs-preferences__child">
                  <span data-i18n="pref_ftl">FrameTime Lock aktiv</span>
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li data-i18n="help_ftl_1">Diese Option hält Eingangs- und Ausgangstiming synchron und behebt den gelegentlich auftretenden horizontalen Bildriss.</li>
                    <li data-i18n="help_ftl_2">Es stehen zwei Methoden zur Verfügung. Bei schwarzem Bildschirm oder vertikalem Versatz die andere Methode ausprobieren.</li>
                  </ul>
                </td>
              </tr>
              <tr>
                <td class="gbs-padding__left-16">FrameTime Lock</td>
                <td
                  class="gbs-icon"
                  gbs-message="5"
                  gbs-message-type="user"
                  gbs-click="normal"
                  gbs-toggle-switch="frameTimeLock"
                >
                  toggle_off
                </td>
              </tr>
              <tr gbs-ftl-method-rows hidden>
                <td colspan="2" class="gbs-preferences__child">
                  <span data-i18n="pref_ftl_method">FrameTime-Lock-Methode</span>
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li data-i18n="help_ftl_method_1">VTotal + VSST: passt vertikale Gesamtzeilenzahl und vertikalen Sync-Beginn gemeinsam an, für präzises Locking.</li>
                    <li data-i18n="help_ftl_method_2">Nur VTotal: passt nur die vertikale Gesamtzeilenzahl an, einfacherer Ansatz.</li>
                  </ul>
                </td>
              </tr>
              <tr gbs-ftl-method-rows hidden>
                <td class="gbs-padding__left-16">VTotal + VSST</td>
                <td
                  class="gbs-icon"
                  gbs-message="j"
                  gbs-message-type="user"
                  gbs-click="normal"
                  gbs-toggle-switch="ftlMethodVtotalVsst"
                >
                  toggle_off
                </td>
              </tr>
              <tr gbs-ftl-method-rows hidden>
                <td class="gbs-padding__left-16">VTotal</td>
                <td
                  class="gbs-icon"
                  gbs-message="k"
                  gbs-message-type="user"
                  gbs-click="normal"
                  gbs-toggle-switch="ftlMethodVtotalOnly"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td colspan="2" class="gbs-preferences__child">
                  <span data-i18n="pref_deint">Deinterlace-Methode</span>
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li data-i18n="help_deint_1">Gbscontrol erkennt interlaced Inhalte und schaltet das Deinterlacing automatisch um.</li>
                    <li data-i18n="help_deint_2">Bob-Methode: praktisch kein Deinterlacing, kein zusätzlicher Lag, flackert aber, kombinierbar mit Scanlines</li>
                    <li data-i18n="help_deint_3">Motion Adaptive: entfernt Flackern, zeigt aber einige Artefakte bei bewegten Details</li>
                    <li data-i18n="help_deint_4">Wenn möglich, die Quelle auf progressive Ausgabe einstellen. Andernfalls wird Motion Adaptive empfohlen.</li>
                  </ul>
                </td>
              </tr>
              <tr>
                <td class="gbs-padding__left-16">Motion Adaptive</td>
                <td
                  gbs-message="r"
                  gbs-message-type="user"
                  gbs-click="normal"
                  class="gbs-icon"
                  gbs-toggle-switch="bob"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td class="gbs-padding__left-16">Bob</td>
                <td
                  gbs-message="q"
                  gbs-message-type="user"
                  gbs-click="normal"
                  class="gbs-icon"
                  gbs-toggle-switch="motionAdaptive"
                >
                  toggle_off
                </td>
              </tr>
              <tr gbs-dev-switch>
                <td>
                  <span data-i18n="pref_devmode">Entwicklermodus</span>
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li data-i18n="help_devmode">Aktiviert das Entwicklermenü mit verschiedenen Debugging-Werkzeugen</li>
                  </ul>
                </td>
                <td class="gbs-icon">toggle_off</td>
              </tr>
              <tr gbs-slot-custom-filters>
                <td>
                  <span data-i18n="pref_slot_filters">Filterung pro Slot speichern</span>
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li data-i18n="help_slot_filters_1">Wenn aktiviert, stellen gespeicherte Slots ihre eigenen Filtereinstellungen wieder her.</li>
                    <li data-i18n="help_slot_filters_2">Wenn deaktiviert, behalten gespeicherte Slots die aktuellen Filtereinstellungen bei.</li>
                  </ul>
                </td>
                <td class="gbs-icon">toggle_off</td>
              </tr>
            </table>
          </fieldset>
        </section>

        <section name="developer" hidden>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend">
              <div class="gbs-icon">input</div>
              <div data-i18n="legend_dev">Entwickler</div>
            </legend>
            <div class="gbs-flex gbs-margin__bottom--16">
              <button class="gbs-button" gbs-output-toggle>
                <div class="gbs-icon">code</div>
                <div data-i18n="btn_console">Konsole umschalten</div>
              </button>
            </div>
            <div class="gbs-flex gbs-margin__bottom--16">
              <button
                gbs-message="-"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__secondary"
              >
                <div class="gbs-icon">keyboard_arrow_left</div>
                <div data-i18n="btn_mem_left">MEM Links</div>
              </button>
              <button
                gbs-message="+"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__secondary"
              >
                <div class="gbs-icon">keyboard_arrow_right</div>
                <div data-i18n="btn_mem_right">MEM Rechts</div>
              </button>
              <button
                gbs-message="1"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__secondary"
              >
                <div class="gbs-icon">keyboard_arrow_left</div>
                <div data-i18n="btn_hs_left">HS Links</div>
              </button>
              <button
                gbs-message="0"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__secondary"
              >
                <div class="gbs-icon">keyboard_arrow_right</div>
                <div data-i18n="btn_hs_right">HS Rechts</div>
              </button>
            </div>
            <div class="gbs-flex">
              <button
                gbs-message="e"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">list</div>
                <div data-i18n="btn_list_options">Optionen auflisten</div>
              </button>
              <button
                gbs-message="i"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">info</div>
                <div data-i18n="btn_show_info">Info anzeigen</div>
              </button>
              <button
                gbs-message=","
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">alarm</div>
                <div data-i18n="btn_get_timings">Video-Timings abrufen</div>
              </button>
            </div>

            <div class="gbs-flex">
              <button
                gbs-message="F"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button gbs-margin__bottom--16"
              >
                <div class="gbs-icon">add_a_photo</div>
                <div data-i18n="btn_freeze">Erfassung einfrieren</div>
              </button>
            </div>

            <div class="gbs-flex">
              <button
                gbs-message="F"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">wb_sunny</div>
                <div data-i18n="btn_adc_filter">ADC-Filter</div>
              </button>
              <button
                gbs-message="l"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">memory</div>
                <div data-i18n="btn_sdram">SDRAM umschalten</div>
              </button>
            </div>
            <div class="gbs-flex">
              <button
                gbs-message="D"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">bug_report</div>
                <div data-i18n="btn_debug_view">Debug-Ansicht</div>
              </button>
            </div>
            <div class="gbs-flex">
              <button
                gbs-message="a"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">add_circle_outline</div>
                <div>HTotal++</div>
              </button>
              <button
                gbs-message="A"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">remove_circle_outline</div>
                <div>HTotal--</div>
              </button>
              <button
                gbs-message="."
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__secondary"
              >
                <div class="gbs-icon">sync_problem</div>
                <div data-i18n="btn_htotal_resync">HTotal resynchronisieren</div>
              </button>
            </div>
            <div class="gbs-flex">
              <button
                gbs-message="n"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">calculate</div>
                <div>PLL divider++</div>
              </button>
              <button
                gbs-message="8"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">invert_colors</div>
                <div data-i18n="btn_sync_invert">Sync invertieren</div>
              </button>
            </div>
            <div class="gbs-flex">
              <button
                gbs-message="m"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">devices_other</div>
                <div>SyncWatcher</div>
              </button>

              <button
                gbs-message="l"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__secondary"
              >
                <div class="gbs-icon">settings_backup_restore</div>
                <div>SyncProcessor</div>
              </button>
            </div>
            <div class="gbs-flex">
              <button
                gbs-message="o"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">insights</div>
                <div>Oversampling</div>
              </button>
              <button
                gbs-message="S"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">settings_input_hdmi</div>
                <div>60/50Hz HDMI</div>
              </button>

              <button
                gbs-message="E"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">bug_report</div>
                <div>IF Auto-Offset</div>
              </button>
            </div>
            <div class="gbs-flex">
              <button
                gbs-message="z"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">format_align_justify</div>
                <div>SOG Level--</div>
              </button>

              <button
                gbs-message="q"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__secondary"
              >
                <div class="gbs-icon">model_training</div>
                <div data-i18n="btn_chip_reset">Chip zurücksetzen</div>
              </button>
            </div>
          </fieldset>
        </section>

        <section name="system" hidden>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend">
              <div class="gbs-icon">bolt</div>
              <div>System</div>
            </legend>
            <div class="gbs-flex">
              <button
                gbs-message="c"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">system_update_alt</div>
                <div data-i18n="btn_ota">OTA aktivieren</div>
              </button>
              <button
                gbs-message="a"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">settings_backup_restore</div>
                <div data-i18n="btn_restart">Neustart</div>
              </button>
              <button
                gbs-message="1"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button gbs-button__control gbs-button__secondary"
              >
                <div class="gbs-icon">settings_backup_restore offline_bolt</div>
                <div data-i18n="btn_reset_defaults">Auf Standard zurücksetzen</div>
              </button>
            </div>
            <div class="gbs-flex">
              <button
                gbs-language-toggle
                class="gbs-button gbs-button__control gbs-button__secondary"
              >
                <div class="gbs-icon">language</div>
                <div gbs-language-label>Sprache: Deutsch</div>
              </button>
            </div>
          </fieldset>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend">
              <div class="gbs-icon">system_update_alt</div>
              <div data-i18n="legend_ota">Online-Update</div>
            </legend>
            <!-- prettier-ignore -->
            <ul class="gbs-help">
              <li data-i18n="help_ota_1">Prüft auf GitHub (manfredi90/gbs-control-mixed) nach neuerer Firmware und installiert sie direkt (mit SHA256-Prüfung)</li>
              <li data-i18n="help_ota_2">Während des Updates wird die Verbindung kurz getrennt; das Gerät startet danach automatisch neu</li>
            </ul>
            <div class="gbs-flex gbs-margin__bottom--16">
              <div class="gbs-button gbs-button__control gbs-ota__tile">
                <div class="gbs-icon">info</div>
                <div><span data-i18n="ota_installed">Installiert:</span> <span gbs-ota-current>…</span></div>
              </div>
              <div class="gbs-button gbs-button__control gbs-ota__tile">
                <div class="gbs-icon">cloud_download</div>
                <div><span data-i18n="ota_available_label">Verfügbar:</span> <span gbs-ota-latest>–</span></div>
              </div>
            </div>
            <div class="gbs-flex">
              <button gbs-ota-check class="gbs-button gbs-button__control">
                <div class="gbs-icon">network_check</div>
                <div data-i18n="btn_ota_check">Nach Update suchen</div>
              </button>
              <button
                gbs-ota-start
                class="gbs-button gbs-button__control gbs-button__secondary"
                hidden
              >
                <div class="gbs-icon">cloud_download</div>
                <div data-i18n="btn_ota_start">Jetzt aktualisieren</div>
              </button>
            </div>
            <div class="gbs-ota__bar" gbs-ota-bar hidden>
              <div class="gbs-ota__bar-fill" gbs-ota-bar-fill></div>
            </div>
            <div class="gbs-ota__message" gbs-ota-message></div>
          </fieldset>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend gbs-fieldset__legend--help"">
              <div class="gbs-icon">sd_card</div>
              <div data-i18n="legend_backup">Backup [nur für dasselbe Gerät]</div>
            </legend>
            <!-- prettier-ignore -->
            <ul class="gbs-help">
              <li data-i18n="help_backup_1">Backup / Wiederherstellung der Konfigurationsdateien</li>
              <li data-i18n="help_backup_2">Backup nur für das aktuelle Gerät gültig</li>
              <!-- <li>Ein Backup ist zwischen Geräten mit derselben Hardware-Revision übertragbar</li> -->
            </ul>
            <div class="gbs-flex">
              <button
                class="gbs-button gbs-button__control gbs-button__secondary gbs-backup-button"
              >
                <div class="gbs-icon">cloud_download</div>
                <div gbs-progress gbs-progress-backup>Backup</div>
              </button>
              <button
                class="gbs-button gbs-button__control gbs-button__secondary"
              >
                <div class="gbs-icon">cloud_upload</div>
                <input type="file" class="gbs-backup-input" accept=".bin"/>
                <div gbs-progress gbs-progress-restore data-i18n="btn_restore">Wiederherstellen</div>
              </button>
            </div>
          </fieldset>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend">
              <div class="gbs-icon">wifi</div>
              <div data-i18n="legend_wifi">WLAN</div>
            </legend>

            <div class="gbs-flex gbs-margin__bottom--16">
              <button class="gbs-button gbs-button__control" gbs-wifi-ap>
                <div class="gbs-icon">location_on</div>
                <div>Access Point</div>
              </button>
              <button class="gbs-button gbs-button__control" gbs-wifi-station>
                <div class="gbs-icon">radio</div>
                <div gbs-wifi-station-ssid>Station</div>
              </button>
            </div>
            <fieldset class="gbs-fieldset" gbs-wifi-list hidden>
              <legend class="gbs-fieldset__legend">
                <div class="gbs-icon">router</div>
                <div data-i18n="legend_ssid_select">SSID auswählen</div>
              </legend>
              <table class="gbs-wifi__list"></table>
            </fieldset>
            <fieldset class="gbs-fieldset gsb-wifi__connect" hidden>
              <legend class="gbs-fieldset__legend">
                <div class="gbs-icon">login</div>
                <div data-i18n="legend_ssid_connect">Mit SSID verbinden</div>
              </legend>
              <div class="gbs-flex">
                <input
                  class="gbs-button gbs-wifi__input"
                  placeholder="SSID"
                  type="text"
                  readonly
                  gbs-input="ssid"
                />
              </div>
              <div class="gbs-flex">
                <input
                  class="gbs-button gbs-wifi__input"
                  data-i18n-ph="ph_password"
                  placeholder="Passwort"
                  type="password"
                  gbs-input="password"
                />
              </div>
              <div class="gbs-flex">
                <button
                  gbs-wifi-connect-button
                  class="gbs-button gbs-button__control gbs-button__secondary"
                >
                  <div class="gbs-icon">network_check</div>
                  <div data-i18n="btn_connect">Verbinden</div>
                </button>
              </div>
            </fieldset>
            <fieldset class="gbs-fieldset">
              <legend class="gbs-fieldset__legend">
                <div class="gbs-icon">dns</div>
                <div>Hostname (mDNS)</div>
              </legend>
              <ul class="gbs-help">
                <!-- prettier-ignore -->
                <li data-i18n="help_hostname_1">Der über mDNS bekanntgegebene Hostname. Zugriff auf das Gerät unter &lt;hostname&gt;.local</li>
                <li data-i18n="help_hostname_2">Erlaubte Zeichen: Buchstaben, Ziffern, Bindestriche. Max. 32 Zeichen. Neustart erforderlich.</li>
              </ul>
              <div class="gbs-flex">
                <input
                  class="gbs-button gbs-wifi__input"
                  type="text"
                  maxlength="32"
                  gbs-input="hostname"
                  placeholder="gbscontrol"
                />
              </div>
              <div class="gbs-flex">
                <button
                  gbs-hostname-save
                  class="gbs-button gbs-button__control gbs-button__secondary"
                >
                  <div class="gbs-icon">save</div>
                  <div data-i18n="btn_save_restart">Speichern &amp; Neustart</div>
                </button>
              </div>
            </fieldset>
          </fieldset>
        </section>
        <section name="prompt" hidden>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend">
              <div class="gbs-icon">keyboard</div>
              <div gbs-prompt-content data-i18n="prompt_title">Eingabe</div>
            </legend>
            <div class="gbs-flex gbs-margin__bottom--16">
              <input
                class="gbs-button"
                type="text"
                gbs-input="prompt-input"
                maxlength="25"
              />
            </div>
            <div class="gbs-flex">
              <button gbs-prompt-cancel class="gbs-button gbs-button__control">
                <div class="gbs-icon">close</div>
                <div data-i18n="btn_cancel">ABBRECHEN</div>
              </button>
              <button
                gbs-prompt-ok
                class="gbs-button gbs-button__control gbs-button__secondary"
              >
                <div class="gbs-icon">done</div>
                <div>OK</div>
              </button>
            </div>
          </fieldset>
        </section>
        <section name="alert" hidden>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend">
              <div class="gbs-icon">warning</div>
              <div data-i18n="alert_title">HINWEIS</div>
            </legend>
            <div
              class="gbs-flex gbs-padding__hor-16 gbs-modal__message"
              gbs-alert-content
            ></div>
            <div class="gbs-flex">
              <button class="gbs-button gbs-button__control" disabled></button>
              <button
                gbs-alert-ok
                class="gbs-button gbs-button__control gbs-button__secondary"
              >
                <div class="gbs-icon">done</div>
                <div>OK</div>
              </button>
            </div>
          </fieldset>
        </section>
        <div class="gbs-output">
          <fieldset class="gbs-fieldset gbs-fieldset-output">
            <legend class="gbs-fieldset__legend">
              <div class="gbs-icon">code</div>
              <div data-i18n="legend_output">Ausgabe</div>
            </legend>
            <div class="gbs-flex gbs-margin__bottom--16" gbs-output-clear>
              <button class="gbs-button gbs-icon">delete_outline</button>
            </div>
            <div class="gbs-flex">
              <textarea
                id="outputTextArea"
                class="gbs-output__textarea"
              ></textarea>
            </div>
          </fieldset>
        </div>
      </div>
      <div class="gbs-loader"><img /></div>
    </div>
    <div class="gbs-wifi-warning" id="websocketWarning">
      <div class="gbs-icon blink_me">signal_wifi_off</div>
    </div>
    <script>
      ${js}
    </script>
  </body>
</html>
