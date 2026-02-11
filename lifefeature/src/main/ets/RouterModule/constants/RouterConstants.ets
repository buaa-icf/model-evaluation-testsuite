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

// Key of the builderMap of the routing table in the RouterModule. The format is as follows:{bundleName}_${pageName}.
export class BuilderNameConstants {
  static readonly socialSecurity: string = 'home_SocialSecurity';
  static readonly chequeSheet: string = 'home_ChequeSheet';
  static readonly residencePermit: string = 'home_ResidencePermit';
  static readonly rentingHouse: string = 'home_RentingHouse';
  static readonly credentials: string = 'home_Credentials';
  static readonly code: string = 'home_Code';
  static readonly homePage: string = 'home';
  static readonly loginPage: string = 'mine_LoginPage';
  static readonly registerPage: string = 'mine_RegisteringPage'
  static readonly forgetPassPage: string = 'mine_ForgetPassword'
  static readonly webPage: string = 'network_webPage'
  static readonly utilsMainPage: string = 'utils_MainPage'
}

// Indicates the key of the routerMap table in the RouterModule.
export class RouterNameConstants {
  static readonly ENTRY_HAP: string = 'EntryHap_Router';
}