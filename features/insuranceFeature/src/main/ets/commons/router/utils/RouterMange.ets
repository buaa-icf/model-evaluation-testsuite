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

/**
 *  用于Navigation路由控制
 */
export class RouterMange {
  static entryHapRouter: NavPathStack = new NavPathStack();

  public static pop(): void {

    RouterMange.entryHapRouter.pop();
  }

  public static clear(): void {
    RouterMange.entryHapRouter.clear();
  }

  public static popToName(name: string): void {
    RouterMange.entryHapRouter.popToName(name);
  }

  public static pushPathByName(name: string, param: Object | null): void {
    RouterMange.entryHapRouter.pushPathByName(name, param);
  }
}