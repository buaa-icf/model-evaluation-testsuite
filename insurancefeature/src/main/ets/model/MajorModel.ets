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

export class majorInfo{
  id:string = new Date().getTime().toString()  // 这种生成方式不好
  describe: string
  title:string
  type: string

  constructor(title:string, describe: string, type: string ){
    this.title = title;
    this.describe = describe;
    this.type = type;
  }
}

export class majorModel{
  getMajorList(): majorInfo[]{
    return [
      new majorInfo('用车养车', '尊享省心服务', 'SealManagement'),
      new majorInfo('生活权益', '畅享E卡折扣', 'AccountSecurity'),
      new majorInfo('健康医疗', '健康全面护航', 'NotificationSettings')
    ]
  }
}

export const Major = new majorModel();
