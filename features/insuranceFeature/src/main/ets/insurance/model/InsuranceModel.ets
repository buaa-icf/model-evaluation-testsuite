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

import PreferredDes from './PreferredDes';
import PreferredItem from './PreferredItem';
import { HashMap } from '@kit.ArkTS';
import SolutionItem from './SolutionItem';
import ItemData from './ItemData';

export class InsuranceModel {
  hotSellData: PreferredItem[] = [
    new PreferredItem($r('app.string.hot_sell1'), $r('app.media.fig1_1'), this.getPreferredDes(),
      $r('app.string.price1'), $r('app.string.page_show2')),
    new PreferredItem($r('app.string.hot_sell2'), $r('app.media.fig2_1'), this.getPreferredDes(),
      $r('app.string.price2')),
  ];
  hotSellTabHeight: number = 109 + 150 + 28
  newProductData: PreferredItem[] = [
    new PreferredItem($r('app.string.hot_sell1'), $r('app.media.fig3_1'), this.getPreferredDes(),
      $r('app.string.price1'), $r('app.string.page_show2')),
    new PreferredItem($r('app.string.hot_sell2'), $r('app.media.fig4_1'), this.getPreferredDes(),
      $r('app.string.price2')),
    new PreferredItem($r('app.string.hot_sell2'), $r('app.media.fig1_1'), this.getPreferredDes(),
      $r('app.string.price2')),
  ];
  newProductHeight: number = 109 + 109 + 150 + 28
  propertyData: PreferredItem[] = [
    new PreferredItem($r('app.string.hot_sell1'), $r('app.media.fig2_1'), this.getPreferredDes(),
      $r('app.string.price1'), $r('app.string.page_show2')),
    new PreferredItem($r('app.string.hot_sell2'), $r('app.media.fig3_1'), this.getPreferredDes(),
      $r('app.string.price2')),
  ];
  propertyHeight: number = 109 + 150 + 28
  healthcareData: PreferredItem[] = [
    new PreferredItem($r('app.string.hot_sell1'), $r('app.media.fig4_1'), this.getPreferredDes(),
      $r('app.string.price1'), $r('app.string.page_show2')),
    new PreferredItem($r('app.string.hot_sell2'), $r('app.media.fig3_1'), this.getPreferredDes(),
      $r('app.string.price2')),
    new PreferredItem($r('app.string.hot_sell1'), $r('app.media.fig2_1'), this.getPreferredDes(),
      $r('app.string.price1'), $r('app.string.page_show2')),
    new PreferredItem($r('app.string.hot_sell2'), $r('app.media.fig1_1'), this.getPreferredDes(),
      $r('app.string.price2')),
    new PreferredItem($r('app.string.hot_sell1'), $r('app.media.fig3_1'), this.getPreferredDes(),
      $r('app.string.price1'), $r('app.string.page_show2')),
    new PreferredItem($r('app.string.hot_sell2'), $r('app.media.fig2_1'), this.getPreferredDes(),
      $r('app.string.price2')),
  ];
  healthcareHeight: number = 109 + 109 + 109 + 109 + 109 + 150 + 28 + 28 + 28
  pensionsData: PreferredItem[] = [
    new PreferredItem($r('app.string.hot_sell1'), $r('app.media.fig1_1'), this.getPreferredDes(),
      $r('app.string.price1'), $r('app.string.page_show2')),
    new PreferredItem($r('app.string.hot_sell2'), $r('app.media.fig2_1'), this.getPreferredDes(),
      $r('app.string.price2')),
  ];
  pensionsHeight: number = 109 + 150 + 28
  travelData: PreferredItem[] = [
    new PreferredItem($r('app.string.hot_sell1'), $r('app.media.fig3_1'), this.getPreferredDes(),
      $r('app.string.price1'), $r('app.string.page_show2')),
    new PreferredItem($r('app.string.hot_sell2'), $r('app.media.fig1_1'), this.getPreferredDes(),
      $r('app.string.price2')),
    new PreferredItem($r('app.string.hot_sell2'), $r('app.media.fig2_1'), this.getPreferredDes(),
      $r('app.string.price2')),
  ];
  travelHeight: number = 109 + 109 + 150 + 28
  seriousIllnessData: PreferredItem[] = [
    new PreferredItem($r('app.string.hot_sell1'), $r('app.media.fig4_1'), this.getPreferredDes(),
      $r('app.string.price1'), $r('app.string.page_show2')),
    new PreferredItem($r('app.string.hot_sell2'), $r('app.media.fig1_1'), this.getPreferredDes(),
      $r('app.string.price2')),
  ];
  seriousIllnessHeight: number = 109 + 150 + 28

  getSwiperImages(): Array<Resource> {
    let swiperImages: Resource[] = [
      $r('app.media.fig1'),
      $r('app.media.fig2'),
    ];
    return swiperImages;
  }

  getPreferredData(): Array<PreferredItem> {
    let preferredData: PreferredItem[] = [
      new PreferredItem($r('app.string.page_show'), $r('app.media.fig1'), this.getPreferredDes(),
        $r('app.string.page_show'), $r('app.string.page_show2')),
      new PreferredItem($r('app.string.page_show'), $r('app.media.fig1'), this.getPreferredDes(),
        $r('app.string.page_show')),
    ];
    return preferredData;
  }

  getPreferredDes(): Array<PreferredDes> {
    let preferredDes: PreferredDes[] = [
      new PreferredDes($r('app.string.des_1_1'), $r('app.string.des_1_2')),
      new PreferredDes($r('app.string.des_2_1'), $r('app.string.des_2_2')),
    ];
    return preferredDes;
  }

  getMap(): HashMap<Resource, PreferredItem[]> {
    let hashMap: HashMap<Resource, PreferredItem[]> = new HashMap();
    try {
      hashMap.set($r('app.string.hot_selling'), this.hotSellData)
      hashMap.set($r('app.string.new_products'), this.newProductData)
      hashMap.set($r('app.string.property'), this.propertyData)
      hashMap.set($r('app.string.healthcare'), this.healthcareData)
      hashMap.set($r('app.string.pensions'), this.pensionsData)
      hashMap.set($r('app.string.travel'), this.travelData)
      hashMap.set($r('app.string.serious_illness'), this.seriousIllnessData)
    } catch (error) {
      console.error('Error occurred while setting data into hashMap:', error);
    }
    return hashMap;
  }

  getSolutionData(): Array<SolutionItem> {
    let preferredDes: SolutionItem[] = [
      new SolutionItem($r('app.string.page_show'), $r('app.media.fig1'), $r('app.media.fig2'), $r('app.media.fig3'),
        $r('app.string.page_show1'), this.getPreferredDes()),
      new SolutionItem($r('app.string.page_show'), $r('app.media.fig2'), $r('app.media.fig1'), $r('app.media.fig3'),
        $r('app.string.page_show2'), this.getPreferredDes()),
    ];
    return preferredDes;
  }

  getThirdGridData(): Array<ItemData> {
    let thirdGridData: ItemData[] = [
      new ItemData('暑期自驾游虽好，但你做好意外风险保障了吗', '2024-07-05', $r('app.media.fig1'), 1489),
      new ItemData('这样的“车险”，车主们要小心了', '2024-07-05', $r('app.media.fig2'), 456),
      new ItemData('暴雨袭击！车险、家财险和人身险如何理赔？', '2024-07-05', $r('app.media.fig3'), 1489),
      new ItemData('被拒保了该怎么办？有什么方法能解决吗？', '2024-07-05', $r('app.media.fig4'), 556)
    ];
    return thirdGridData;
  }

  getSolutionItem(): Array<SolutionItem> {
    let solutionItems: SolutionItem[] = [
      new SolutionItem('职场人方案', $r('app.media.fa_img1'), $r('app.media.my_top_bg'), $r('app.media.solution_avatar'),
        '公司白领、爱旅行',
        this.getSolutionAd()),
      new SolutionItem('中老年人方案', $r('app.media.fa_img1'), $r('app.media.my_top_bg'), $r('app.media.solution_avatar'),
        '保障退休父母晚年安康', this.getSolutionAd2()),
      new SolutionItem('儿童方案', $r('app.media.fa_img1'), $r('app.media.my_top_bg'), $r('app.media.solution_avatar'),
        '好奇心强，爱运动', this.getSolutionAd3()),
    ];
    return solutionItems;
  }

  getSolutionAd(): Array<PreferredDes> {
    let preferredDes: PreferredDes[] = [
      new PreferredDes('400万', '医疗险'),
      new PreferredDes('28万', '重疾险'),
      new PreferredDes('10万', '意外险'),
      new PreferredDes('按需', '商业养老保险'),
    ];
    return preferredDes;
  }

  getSolutionAd2(): Array<PreferredDes> {
    let preferredDes: PreferredDes[] = [
      new PreferredDes('400万', '医疗险'),
      new PreferredDes('400万', '防癌险'),
      new PreferredDes('20万', '意外险'),
    ];
    return preferredDes;
  }

  getSolutionAd3(): Array<PreferredDes> {
    let preferredDes: PreferredDes[] = [
      new PreferredDes('400万', '少儿医疗险'),
      new PreferredDes('50万', '少儿重疾险'),
      new PreferredDes('38万', '意外险'),
    ];
    return preferredDes;
  }
}


export default new InsuranceModel();