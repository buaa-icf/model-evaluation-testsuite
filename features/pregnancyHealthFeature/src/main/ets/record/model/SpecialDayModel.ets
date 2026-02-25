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

import { Constants } from '../constants/Constants';

export interface specialDayData {
  color: ResourceStr
  title: string
}

// 月经
export const MenstruationDayList: specialDayData[] = [
  { color: Constants.MENSES_COLOR, title: '月经期' },
  { color: Constants.FORECAST_MENSES_COLOR, title: '预测经期' },
  { color: Constants.OVULATION_COLOR, title: '排卵期' }
];

// 孕期
export const PregnancyDayList: specialDayData[] = [
  { color: Constants.EARLY_PREGNANCY_COLOR, title: '早期' },
  { color: Constants.MID_PREGNANCY_COLOR, title: '中期' },
  { color: Constants.LATE_PREGNANCY_COLOR, title: '晚期' }
];

// 育儿
export const ParentingDayList: specialDayData[] = [
  { color: Constants.POSTPARTUM_COLOR, title: '产后复健' }
];

