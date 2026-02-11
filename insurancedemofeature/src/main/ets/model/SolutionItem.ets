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

import PreferredDes from './PreferredDes';

export default class SolutionItem {
  title: Resource | string;
  img1: Resource;
  img2: Resource;
  img3: Resource;
  des: Resource | string;
  advantage?: Array<PreferredDes>

  constructor(title: Resource | string, img1: Resource, img2: Resource, img3: Resource, des: Resource | string, advantage?: Array<PreferredDes>) {
    this.title = title;
    this.img1 = img1;
    this.img2 = img2;
    this.img3 = img3;
    this.des = des;
    this.advantage = advantage;
  }
}