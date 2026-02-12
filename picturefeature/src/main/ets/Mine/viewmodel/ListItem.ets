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

export interface ListItem {
  iconUrl: string;
  name: string;
}

export enum PathName {
  ORDER = '订单',
  SETTING = '设置',
  HELP = '帮助中心',
  FEEDBACK = '意见反馈',
  SCAN = '扫码登录',
  SAFE = '隐私政策',
  DOC = '用户协议',
  ABOUT = '关于'
}