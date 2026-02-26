/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

export class TakeOutAddressInfo {
  name: string = '';
  sex?: boolean;
  phone: string = '';
  address?: string;
  addressDetail: string = '';
  label: string = '';
  isDefault: boolean = false;
}

export const addressInfos: TakeOutAddressInfo[] = [
  {
    'name': '张三',
    'sex': true,
    'phone': '180xxxx1234',
    'address': '',
    'addressDetail': '华为南京研究所N15',
    'label': '公司',
    'isDefault': true
  },
  {
    'name': '张三',
    'sex': true,
    'phone': '180xxxx1234',
    'address': '',
    'addressDetail': '华为南京研究所N99',
    'label': '家',
    'isDefault': true
  }
];