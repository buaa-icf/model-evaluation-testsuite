/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 * http://www.apache.org/licenses/LICENSE-2.0
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { emitter } from '@kit.BasicServicesKit';
import { PageCode } from '../../cityCode/pages/PageCode';
import { OtherCode } from '../../otherCityCode/pages/OtherCode';

interface CityParam {
  cityName: string;
}

@Component
export struct PayPage {
  @Provide('cityCode') pageStack1: NavPathStack = new NavPathStack();
  @State cityName: string = '';

  build() {
    Navigation(this.pageStack1) {
    }
    .onAppear(() => {
      this.pageStack1.pushPathByName('PageCode', null);
      emitter.on('cityChange', async (event) => {
        let city = event.data as CityParam;
        this.cityName = city.cityName;

        if (this.cityName === '南京市') {
          this.pageStack1.pushPathByName('PageCode', null);
        } else {
          this.pageStack1.pushPathByName('OtherCode', null);
        }
      });
    })
    .hideNavBar(true)
    .navDestination(this.pageMap)
  }

  @Builder
  pageMap(name: string) {
    if (name === 'PageCode') {
      PageCode()
    } else if (name === 'OtherCode') {
      OtherCode()
    }
  }
}