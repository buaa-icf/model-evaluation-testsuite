/*
 *   Copyright (c) 2025 Huawei Device Co., Ltd.
 *   Licensed under the Apache License, Version 2.0 (the "License");
 *   you may not use this file except in compliance with the License.
 *   You may obtain a copy of the License at
 *
 *       http://www.apache.org/licenses/LICENSE-2.0
 *
 *   Unless required by applicable law or agreed to in writing, software
 *   distributed under the License is distributed on an "AS IS" BASIS,
 *   WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 *   See the License for the specific language governing permissions and
 *   limitations under the License.
 */

export class CommonConstants {
  /**
   * Breakpoint sm.
   */
  static readonly BREAK_POINT_SM: string = 'sm';
  /**
   * Breakpoint md.
   */
  static readonly BREAK_POINT_MD: string = 'md';
  /**
   * Breakpoint lg.
   */
  static readonly BREAK_POINT_LG: string = 'lg';
  /**
   * The break point value.
   */
  static readonly BREAK_POINTS_VALUE: Array<string> = ['320vp', '600vp', '840vp'];
  /**
   * The number of columns for SM device.
   */
  static readonly COLUMN_SM: number = 4;
  /**
   * The number of columns for MD device.
   */
  static readonly COLUMN_MD: number = 8;
  /**
   * The number of columns for LG device.
   */
  static readonly COLUMN_LG: number = 12;
  /**
   * Current component width: 0 grids.
   */
  static readonly SPAN_ONE: number = 1;
  static readonly TAB_BAR_L_WIDTH: number = 56;
  static readonly FONT_SIZE_12: number = 12;
  static readonly FONT_SIZE_14: number = 14;
  static readonly FONT_SIZE_16: number = 16;
  static readonly FONT_SIZE_18: number = 18;
  static readonly FONT_SIZE_20: number = 20;
  static readonly FONT_SIZE_22: number = 22;
  static readonly FONT_SIZE_24: number = 24;
  static readonly FULL_WIDTH: string = '100%';
  static readonly FULL_HEIGHT: string = '100%';
  static readonly PADDING: number = 12;
  static readonly FILLET: number = 10;
  static readonly ANIMATION_DURATION: number = 400;
  static readonly MAIN_COLOR: string = '#9370db';
  static readonly MAIN_COLOR_LIGHT: string = '#999370db';
  static readonly MAIN_BACKGROUND_COLOR: string = '#edeaf1';
  static readonly WHITE_COLOR: string = '#ffffff';
  static readonly TEXT_INPUT_HEIGHT: number = 32;
  static readonly SEARCH_ICON_SIZE: number = 24;
  static readonly ICON_SIZE_24: number = 24;
  static readonly ICON_SIZE_18: number = 18;
  static readonly ICON_SIZE_14: number = 14;
  static readonly FONT_WEIGHT_SEVEN: number = 700;
  static readonly FONT_WEIGHT_FIVE: number = 500;
  static readonly FONT_WEIGHT_FOUR: number = 400;
  static readonly TAB_LINE_WIDTH: number = 20;
  static readonly TAB_LINE_HEIGHT: number = 3;
  static readonly WECHAT_IMAGE_HEIGHT: number = 150;
  static readonly BANNER_HEIGHT_NORMAL: number = 120;
  static readonly BANNER_HEIGHT_LG: number = 150;
  static readonly TOGGLE_SIZE: number = 30;
}
