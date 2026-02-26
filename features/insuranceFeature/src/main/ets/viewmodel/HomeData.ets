/*
 *
 *  * Copyright (c) 2025 Huawei Device Co., Ltd.
 *  * Licensed under the Apache License, Version 2.0 (the "License");
 *  * you may not use this file except in compliance with the License.
 *  * You may obtain a copy of the License at
 *  *
 *  *     http://www.apache.org/licenses/LICENSE-2.0
 *  *
 *  * Unless required by applicable law or agreed to in writing, software
 *  * distributed under the License is distributed on an "AS IS" BASIS,
 *  * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 *  * See the License for the specific language governing permissions and
 *  * limitations under the License.
 *
 */

export const searchSwiper: Resource[] = [
  $r('app.string.swiper_search_key1'),
  $r('app.string.swiper_search_key2'),
  $r('app.string.swiper_search_key3')
]

export class ButtonInfoModel {
  index?: number = 0;
  img: Resource = $r('app.media.icon');
  title: Resource | string = '';
}

export const recommendsButtons: ButtonInfoModel[] = [
  {
    index: 0,
    img: $r('app.media.check_insurance_policies'),
    title: $r('app.string.check_insurance_policy')
  },
  {
    index: 1,
    img: $r('app.media.car_insurance_renewal'),
    title: $r('app.string.car_insurance_renewal')
  },
  {
    index: 2,
    img: $r('app.media.happiness_icon'),
    title: $r('app.string.fu_shou_year')
  },
  {
    index: 3,
    img: $r('app.media.high_end_medical_treatment'),
    title: $r('app.string.high_end_medical_treatment')
  }
]

export const allButtonsPart: ButtonInfoModel[] = [
  {
    img: $r('app.media.car_insurance_calc'),
    title: $r('app.string.all_button_title_1')
  },
  {
    img: $r('app.media.rss'),
    title: $r('app.string.all_button_title_2')
  },
  {
    img: $r('app.media.policy_change'),
    title: $r('app.string.all_button_title_3')
  },
  {
    img: $r('app.media.road_rescue'),
    title: $r('app.string.all_button_title_4')
  },
  {
    img: $r('app.media.new_gift'),
    title: $r('app.string.all_button_title_5')
  },
  {
    img: $r('app.media.guaranteed_e_loan'),
    title: $r('app.string.all_button_title_6')
  },
  {
    img: $r('app.media.financial_investment'),
    title: $r('app.string.all_button_title_7')
  },
  {
    img: $r('app.media.check_gift'),
    title: $r('app.string.all_button_title_8')
  },
  {
    img: $r('app.media.zbj'),
    title: $r('app.string.all_button_title_9')
  },
  {
    img: $r('app.media.health_test'),
    title: $r('app.string.all_button_title_10')
  }
]

export const allButtonsOthers: ButtonInfoModel[] = [
  {
    img: $r('app.media.new_citizen'),
    title: $r('app.string.all_button_title_11')
  },
  {
    img: $r('app.media.cbd2'),
    title: $r('app.string.all_button_title_12')
  },
  {
    img: $r('app.media.rss'),
    title: $r('app.string.all_button_title_13')
  },
  {
    img: $r('app.media.insurance_price'),
    title: $r('app.string.all_button_title_14')
  },
  {
    img: $r('app.media.car_insurance_service'),
    title: $r('app.string.all_button_title_15')
  },
  {
    img: $r('app.media.outlet_service'),
    title: $r('app.string.all_button_title_16')
  },
  {
    img: $r('app.media.health_news'),
    title: $r('app.string.all_button_title_17')
  },
  {
    img: $r('app.media.life_charge'),
    title: $r('app.string.all_button_title_18')
  },
  {
    img: $r('app.media.reserved_parking_space'),
    title: $r('app.string.all_button_title_11')
  },
  {
    img: $r('app.media.new_people'),
    title: $r('app.string.all_button_title_11')
  }
]

export class TabItemModel {
  index?: number = 0;
  img?: Resource = $r('app.media.ic_tab');
  title: Resource | string = '';
}

export const recommendsTabs: TabItemModel[] = [
  {
    index: 0,
    img: $r('app.media.fig2'),
    title: $r('app.string.recommends_tab_title_1')
  },
  {
    index: 1,
    img: $r('app.media.fig4'),
    title: $r('app.string.recommends_tab_title_2')
  },
  {
    index: 2,
    img: $r('app.media.fig2'),
    title: $r('app.string.recommends_tab_title_3')
  },
  {
    index: 3,
    img: $r('app.media.fig4'),
    title: $r('app.string.recommends_tab_title_4')
  },
  {
    index: 4,
    img: $r('app.media.fig2'),
    title: $r('app.string.recommends_tab_title_5')
  },
  {
    index: 5,
    img: $r('app.media.fig4'),
    title: $r('app.string.recommends_tab_title_6')
  }
]

export class recommendInsuranceItem {
  img: Resource = $r('app.media.ic_tab');
  title: Resource | string = '';
  description: Resource | string = '';
  price: Resource | string = '';
  recommendReason: Resource | string = '';
}

export const recommendInsuranceList: recommendInsuranceItem[] = [
  {
    img: $r('app.media.fig2'),
    title: $r('app.string.recommends_insurance_title'),
    description: $r('app.string.recommends_insurance_description'),
    price: $r('app.string.recommends_insurance_price'),
    recommendReason: $r('app.string.recommends_insurance_reason'),
  },
  {
    img: $r('app.media.fig2'),
    title: $r('app.string.recommends_insurance_title'),
    description: $r('app.string.recommends_insurance_description'),
    price: $r('app.string.recommends_insurance_price'),
    recommendReason: $r('app.string.recommends_insurance_reason'),
  },
  {
    img: $r('app.media.fig2'),
    title: $r('app.string.recommends_insurance_title'),
    description: $r('app.string.recommends_insurance_description'),
    price: $r('app.string.recommends_insurance_price'),
    recommendReason: $r('app.string.recommends_insurance_reason'),
  }
]

export const headlinesTabs: TabItemModel[] = [
  {
    index: 0,
    title: $r('app.string.headlines_tabs_1')
  },
  {
    index: 1,
    title: $r('app.string.headlines_tabs_2')
  },
  {
    index: 2,
    title: $r('app.string.headlines_tabs_3')
  },
  {
    index: 3,
    title: $r('app.string.headlines_tabs_4')
  },
  {
    index: 4,
    title: $r('app.string.headlines_tabs_5')
  },
  {
    index: 5,
    title: $r('app.string.headlines_tabs_6')
  },
  {
    index: 6,
    title: $r('app.string.headlines_tabs_7')
  },
  {
    index: 7,
    title: $r('app.string.headlines_tabs_8')
  },
  {
    index: 8,
    title: $r('app.string.headlines_tabs_9')
  }
]

export class headlinesDataItem {
  title: Resource | string = '';
  time: Resource | string = '';
  img: Resource = $r('app.media.ic_tab');
}

export const headlinesDataList: headlinesDataItem[] = [
  {
    title: $r('app.string.headlines_data_title'),
    time: $r('app.string.headlines_data_time'),
    img: $r('app.media.fig4')
  },
  {
    title: $r('app.string.headlines_data_title'),
    time: $r('app.string.headlines_data_time'),
    img: $r('app.media.fig4')
  },
  {
    title: $r('app.string.headlines_data_title'),
    time: $r('app.string.headlines_data_time'),
    img: $r('app.media.fig4')
  },
  {
    title: $r('app.string.headlines_data_title'),
    time: $r('app.string.headlines_data_time'),
    img: $r('app.media.fig4')
  },
  {
    title: $r('app.string.headlines_data_title'),
    time: $r('app.string.headlines_data_time'),
    img: $r('app.media.fig4')
  }
]