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
import { RouterModel } from '../model/RouterModel';
import Logger from './Logger';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { BuilderNameConstants } from '../constants/RouterConstants';

function callHarInit(router: RouterModel) {
  switch (router.builderName) {
    case BuilderNameConstants.chequeSheet:
      import("../../home/pages/ChequeSheetPage");
      break;
    case BuilderNameConstants.rentingHouse:
      import("../../home/pages/RentingHousePage");
      break;
    case BuilderNameConstants.residencePermit:
      import("../../home/pages/ResidencePermitPage");
      break;
    case BuilderNameConstants.socialSecurity:
      import("../../home/pages/SocialSecurityPage");
      break;
    case BuilderNameConstants.credentials:
      import("../../home/pages/CredentialsPage");
      break;
    case BuilderNameConstants.code:
      import("../../home/pages/CodePage");
      break;
    case BuilderNameConstants.webPage:
      import("../../network/components/mainpage/webPage");
      break;
    case BuilderNameConstants.loginPage:
      import('../../mine/components/mainpage/LoginPage');
      break;
    default:
      break;
  }
}

export class RouterModule {
  static builderMap: Map<string, WrappedBuilder<[object]>> = new Map<string, WrappedBuilder<[object]>>();
  static routerMap: Map<string, NavPathStack> = new Map<string, NavPathStack>();

  // Registering a builder by name.
  public static registerBuilder(builderName: string, builder: WrappedBuilder<[object]>): void {
    RouterModule.builderMap.set(builderName, builder);
  }

  // Get builder by name.
  public static getBuilder(builderName: string): WrappedBuilder<[object]> {
    const builder = RouterModule.builderMap.get(builderName);
    if (!builder) {
      Logger.info('not found builder ' + builderName);
    }
    return builder as WrappedBuilder<[object]>;
  }

  // Registering a router by name.
  public static createRouter(routerName: string, router: NavPathStack): void {
    RouterModule.routerMap.set(routerName, router);
  }

  // Get router by name.
  public static getRouter(routerName: string): NavPathStack {
    return RouterModule.routerMap.get(routerName) as NavPathStack;
  }

  // Jumping to a Specified Page by Obtaining the Page Stack.
  public static async push(router: RouterModel): Promise<void> {
    // Dynamically import the page to be redirected to.
    // await import(harName).then((ns: ESObject): Promise<void> => ns.harInit(router.builderName));
    try {
      callHarInit(router)
      RouterModule.getRouter(router.routerName).pushPath({ name: router.builderName, param: router.param });
    } catch (err) {
      hilog.info(0x0000,"ccTest",err.message)
    }
  }

  // Obtain the page stack and pop it.
  public static pop(routerName: string): void {
    // Find the corresponding route stack for pop.
    RouterModule.getRouter(routerName).pop();
  }

  // Get the page stack and clear it.
  public static clear(routerName: string): void {
    // Find the corresponding route stack for pop.
    RouterModule.getRouter(routerName).clear();
  }

  // Directly jump to the specified route.
  public static popToName(routerName: string, builderName: string): void {
    RouterModule.getRouter(routerName).popToName(builderName);
  }
}
