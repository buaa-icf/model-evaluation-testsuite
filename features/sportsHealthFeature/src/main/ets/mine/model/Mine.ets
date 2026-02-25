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

export interface InfoItem {
  id: string;
  title: Resource;
  icon?: Resource;
}

export const mineInfoList: InfoItem[] = [
  {
    id: '1',
    title: $r('app.string.mine_personal_data')
  },
  {
    id: '2',
    title: $r('app.string.mine_check_updates')
  },
  {
    id: '3',
    title: $r('app.string.user_policy_about')
  },
  {
    id: '4',
    title: $r('app.string.set_about')
  },
  {
    id: '5',
    title: $r('app.string.personal_policy_about')
  },
  {
    id: '6',
    title: $r('app.string.mine_about')
  },
  {
    id: '7',
    title: $r('app.string.permission_about')
  },
  {
    id: '8',
    title: $r('app.string.new_about')
  },
  {
    id: '9',
    title: $r('app.string.new_ask_about')
  },
  {
    id: '10',
    title: $r('app.string.cache_about')
  },
  {
    id: '11',
    title: $r('app.string.opinion_about')
  },
  {
    id: '12',
    title: $r('app.string.health_report')
  },
  {
    id: '13',
    title: $r('app.string.heart_monitoring')
  }
];