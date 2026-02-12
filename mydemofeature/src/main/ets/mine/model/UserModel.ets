/*
 *   Copyright (c) 2025 Huawei Device Co., Ltd.
 *   Licensed under the Apache License, Version 2.0 (the "License");
 *   you may not use this file except in compliance with the License.
 *   You may obtain a copy of the License at
 *
 *       http://www.apache.org/licenses/LICENSE-2.0
 *
 *   Unless required by applicable law or agreed to in writing, software
 *   distributed under the License is distributed on an "AS IS" BASIS,
 *   WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 *   See the License for the specific language governing permissions and
 *   limitations under the License.
 */

export interface UserDataInterface{
  userHeadPortrait: ResourceStr
  userName: string
  level: number
  birthday: string
  age: number
  userHeight: string
  maritalStatus: string
  city: string
  IP: string
}


export const UserData: UserDataInterface = {
  userHeadPortrait: $r('app.media.ic_person'),
  userName: '优质用户',
  level: 2,
  birthday: '2003年1月1日',
  age: 21,
  userHeight: '170',
  maritalStatus: '未婚',
  city: '南京',
  IP: '江苏'
}

