/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

export class NavInfo {
  phone: number; //标题
  name: string;

  constructor(phone: number, name: string) {
    this.phone = phone;
    this.name = name;
  }
}

export class BusinessInfo {
  icon: Resource;
  text: ResourceStr;
  iconBig?: Resource;

  constructor(icon: Resource, text: ResourceStr, iconBig?: Resource) {
    this.icon = icon;
    this.text = text;
    this.iconBig = iconBig;
  }
}

class HomeViewModel {
  getMainBusiness(): BusinessInfo[] {
    let mainBusiness: BusinessInfo[] = [
      new BusinessInfo($r('app.media.back_'), $r('app.string.home_first_3')),
      new BusinessInfo($r('app.media.back_'), $r('app.string.home_first_4')),
    ];
    return mainBusiness;
  }

  getMainBusinessBuild(): BusinessInfo[] {
    let mainBusinessList: BusinessInfo[] = [
      new BusinessInfo($r('app.media.message1'), $r('app.string.home_account_1')),
      new BusinessInfo($r('app.media.phone_b'), $r('app.string.home_details_1')),
      new BusinessInfo($r('app.media.email_9'), $r('app.string.home_transfers_1')),
      new BusinessInfo($r('app.media.more_9'), $r('app.string.home_loans_1'))
    ];
    return mainBusinessList;
  }
}

export default new HomeViewModel();