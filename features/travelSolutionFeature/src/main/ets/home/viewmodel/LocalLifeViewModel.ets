/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 * http://www.apache.org/licenses/LICENSE-2.0
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { httpRequestGet, ResponseResult } from '../../common/utils/HttpUtil';
import { ILocalData, LOCAL_DATA } from './MockData';


class LocalLifeViewModel {
  constructor() {
  }

  getLocalLifeList(): Promise<ILocalData[]> {
    return new Promise((resolve: Function) => {
      let url = ``;
      httpRequestGet(url).then((data: ResponseResult) => {
        if (data.code === 'success') {
          resolve(data.data);
        } else {
          resolve(LOCAL_DATA);
        }
      }).catch(() => {
        resolve(LOCAL_DATA);
      });
    })
  }
}

export default new LocalLifeViewModel();