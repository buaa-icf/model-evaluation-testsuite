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

import { common, Want } from '@kit.AbilityKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { hilog } from '@kit.PerformanceAnalysisKit';

interface ConversationDataInterface {
  name: string;
  msg: string;
  time: string;
  icon: Resource;
};

const conversationListData: ConversationDataInterface[] = [
  {
    name: 'Smile',
    msg: '到哪里了？',
    time: '下午5:32',
    icon: $r('app.media.mother')
  },
  {
    name: 'Lily',
    msg: '8月20有画展，一起去不？',
    time: '下午4:12',
    icon: $r('app.media.Lily')
  },
  {
    name: 'Joye',
    msg: '我到楼下了',
    time: '下午2:29',
    icon: $r('app.media.Joye')
  },
  {
    name: 'Tom',
    msg: '昨天的事情了',
    time: '昨天',
    icon: $r('app.media.Tom')
  },
  {
    name: 'Kate',
    msg: '哈哈哈',
    time: '星期三',
    icon: $r('app.media.Kate')
  },
  {
    name: 'Angela',
    msg: '你上次涂的口红颜色好好看，什么色号',
    time: '星期三',
    icon: $r('app.media.Angela')
  },
  {
    name: '羽毛球小分队',
    msg: '大家到球场了吗',
    time: '星期二',
    icon: $r('app.media.team_a')
  },
  {
    name: 'Ady',
    msg: '没问题',
    time: '星期一',
    icon: $r('app.media.Ady')
  },
  {
    name: 'Baiansy',
    msg: '在吗',
    time: '星期一',
    icon: $r('app.media.Lily')
  },
  {
    name: 'Ben',
    msg: '说话',
    time: '星期一',
    icon: $r('app.media.Kate')
  },
  {
    name: 'Mike',
    msg: '在吗',
    time: '星期一',
    icon: $r('app.media.Ady')
  },
];

class ConversationViewModel {
  public startAppletAbility(context: common.UIAbilityContext, index: number): void {
    const want: Want = {
      bundleName: context.applicationInfo.name,
      abilityName: 'AppletAbility',
      parameters: {
        position: index
      }
    };
    try {
      context.startAbility(want, (err: BusinessError) => {
        if (err.code) {
        }
      });
    } catch (error) {
      hilog.error(0x00004, 'ConversationViewModel', '%{public}s', error);
    }
  }

  public startDocumentAbility(context: common.UIAbilityContext, index: number): void {
    const want: Want = {
      bundleName: context.applicationInfo.name,
      abilityName: 'DocumentAbility',
      parameters: {
        position: index
      }
    };
    try {
      context.startAbility(want, (err: BusinessError) => {
        if (err.code) {
        }
      });
    } catch (error) {
    }
  }
}

export { ConversationDataInterface, conversationListData, ConversationViewModel };