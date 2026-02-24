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

export class RegionData {
  code: string = '0';
  /**
   * 地区id
   */
  id: number = 0;
  leaf: boolean = false;
  /**
   * 地区名字
   */
  name: string = '';
  icon: string = '';
  /**
   * 父节点id
   */
  parentId: number = 0;
  parentNumberCode: string = '0';
  status: string = '0';
}