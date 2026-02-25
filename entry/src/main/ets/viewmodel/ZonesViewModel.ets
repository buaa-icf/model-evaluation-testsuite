/*
 * Copyright (c) 2023 Huawei Device Co., Ltd.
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

import ZonesItem from './ZonesItem';

class ZonesViewModel {
  getZonesList(): ZonesItem[] {
    return defaultList;
  }

  getZonesByIndex(index: number): ZonesItem {
    return defaultList[index];
  }
}

let zonesViewModel = new ZonesViewModel();

export default zonesViewModel as ZonesViewModel;

const defaultList: ZonesItem[] = [
  {
    id: 0,
    moduleName: 'com.example.modelEvaluationSuite',
    abilityName: 'EducationFeatureAbility',
    thumbnail: $r('app.media.education')
  },
  {
    id: 1,
    moduleName: 'com.example.modelEvaluationSuite',
    abilityName: 'HarmonyMusicFeatureAbility',
    thumbnail: $r('app.media.music')
  },
  {
    id: 2,
    moduleName: 'com.example.modelEvaluationSuite',
    abilityName: 'FoodFeatureAbility',
    thumbnail: $r('app.media.food')
  },
  {
    id: 3,
    moduleName: 'com.example.modelEvaluationSuite',
    abilityName: 'InsuranceFeatureAbility',
    thumbnail: $r('app.media.insurance')
  },
  {
    id: 4,
    moduleName: 'com.example.modelEvaluationSuite',
    abilityName: 'MultiShoppingFeatureAbility',
    thumbnail: $r('app.media.shopping')
  },
  {
    id: 5,
    moduleName: 'com.example.modelEvaluationSuite',
    abilityName: 'LifeFeatureAbility',
    thumbnail: $r('app.media.life')
  },
  {
    id: 6,
    moduleName: 'com.example.modelEvaluationSuite',
    abilityName: 'NewsSolutionFeatureAbility',
    thumbnail: $r('app.media.news')
  },
  {
    id: 7,
    moduleName: 'com.example.modelEvaluationSuite',
    abilityName: 'PictureFeatureAbility',
    thumbnail: $r('app.media.picture')
  },
  {
    id: 8,
    moduleName: 'com.example.modelEvaluationSuite',
    abilityName: 'SportsHealthFeatureAbility',
    thumbnail: $r('app.media.sport')
  },
  {
    id: 9,
    moduleName: 'com.example.modelEvaluationSuite',
    abilityName: 'IntegrateOfficeFeatureAbility',
    thumbnail: $r('app.media.office')
  },
  {
    id: 10,
    moduleName: 'com.example.modelEvaluationSuite',
    abilityName: 'TouristparkFeatureAbility',
    thumbnail: $r('app.media.park')
  },
  {
    id: 11,
    moduleName: 'com.example.modelEvaluationSuite',
    abilityName: 'PregnancyHealthFeatureAbility',
    thumbnail: $r('app.media.pregnancyHealth')
  },
  {
    id: 12,
    moduleName: 'com.example.modelEvaluationSuite',
    abilityName: 'TravelsolutionFeatureAbility',
    thumbnail: $r('app.media.travel')
  }
]
