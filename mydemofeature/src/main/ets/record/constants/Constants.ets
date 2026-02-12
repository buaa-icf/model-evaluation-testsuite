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

import { CommonConstants } from '../../common/Index'

export class Constants {
  static readonly MENSES_NAME: string = '经期';
  static readonly MENSES_COLOR: string = CommonConstants.MAIN_COLOR;
  static readonly FORECAST_MENSES_COLOR: string = CommonConstants.MAIN_COLOR_LIGHT;
  static readonly OVULATION_COLOR: string = '#ffbab063';
  static readonly PREGNANT_NAME: string = '孕期';
  static readonly EARLY_PREGNANCY_COLOR: string = '#998e236b';
  static readonly MID_PREGNANCY_COLOR: string = '#cc8e236b';
  static readonly LATE_PREGNANCY_COLOR: string = '#8E236B';
  static readonly PARENTING_NAME: string = '育儿';
  static readonly POSTPARTUM_COLOR: string = '#CD7F32';
  static readonly CALENDAR_NUM_COLOR: string = '#ff64370e';
  static readonly CALENDAR_NUM_SELECT_COLOR: string = '#ffe53ce5';
  static readonly CALENDAR_SIZE: number = 43;
  static readonly MENSES_DATE: number[] = [2, 3, 4, 5, 6, 7, 8];
  static readonly FORECAST_MENSES_DATE: number[] = [2, 3, 4, 5, 6, 7, 8];
  static readonly OVULATION_DATE: number[] = [13, 14, 15, 16, 17, 18, 19, 20];
  static readonly CALENDAR_OFFSET_X: number = 80;
}


