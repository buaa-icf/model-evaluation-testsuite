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

export class functionInfo {
  icon: ResourceStr
  title: string

  constructor(icon: ResourceStr, title: string) {
    this.icon = icon;
    this.title = title;
  }
}

export class functionModel {
  getFunctionGrid(): functionInfo[] {
    return [
      new functionInfo($r("app.media.ic_product_normal"), '我的订单'),
      new functionInfo($r("app.media.ic_empty"), '我的理赔'),
      new functionInfo($r("app.media.shopping_cart"), '我的资产'),
      new functionInfo($r("app.media.pin_drop"), '我的钱包'),
      new functionInfo($r("app.media.ic_product_normal"), '我的爱车'),
      new functionInfo($r("app.media.ic_empty"), '常用信息'),
      new functionInfo($r("app.media.shopping_cart"), '精彩活动'),
      new functionInfo($r("app.media.pin_drop"), '网点服务'),
      new functionInfo($r("app.media.ic_product_normal"), '投保暂存'),
      new functionInfo($r("app.media.ic_empty"), '在线客服'),
      new functionInfo($r("app.media.shopping_cart"), '意见反馈'),
      new functionInfo($r("app.media.pin_drop"), '版本更新')
    ]
  }
}

export const Function = new functionModel();