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

import dataPreferences from '@ohos.data.preferences';
import preferences from '@ohos.data.preferences';
import common from '@ohos.app.ability.common';
import { Logger } from '../common/utils/Logger';

class PreferencesUtil {
  preMap: Map<string, dataPreferences.Preferences> = new Map();

  loadPreferences(context: common.UIAbilityContext, name: string) {
    try {
      let options: preferences.Options = { name: name };
      let pref = dataPreferences.getPreferencesSync(context, options);
      this.preMap.set(name, pref);
    } catch (e) {
      Logger.error(e);
    }
  }

  async putPreferencesValue(name: string, key: string, value: dataPreferences.ValueType) {
    if (!this.preMap.has(name)) {
      return;
    }
    try {
      let pref = this.preMap.get(name) as dataPreferences.Preferences;
      await pref.put(key, value);
      await pref.flush();
    } catch (e) {
      Logger.error(e);
    }
  }

  async getPreferencesValue(name: string, key: string,
    defValue: dataPreferences.ValueType): Promise<dataPreferences.ValueType | undefined> {
    if (!this.preMap.has(name)) {
      return defValue;
    }
    try {
      let pref = this.preMap.get(name) as dataPreferences.Preferences;
      let value = await pref.get(key, defValue);
      return value;
    } catch (e) {
      Logger.error(e);
      return defValue;
    }
  }

  hasPreferenceKey(name: string, key: string): boolean | undefined {
    if (!this.preMap.has(name)) {
      return false;
    }
    let pref = this.preMap.get(name) as dataPreferences.Preferences;
    let isExist: boolean = pref.hasSync(key);
    return isExist;
  }

  async deletePreferenceKey(name: string, key: string) {
    if (!this.preMap.has(name)) {
      return;
    }
    let pref = this.preMap.get(name) as dataPreferences.Preferences;
    pref.deleteSync(key);
    await pref.flush();
  }
}

const preferencesUtil = new PreferencesUtil();

export default preferencesUtil as PreferencesUtil;