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

import ItemData2 from './ItemData2';

export interface ButtonInfoModel {
  index: number;
  img: Resource;
  selectImg: Resource;
  title: string;
}

export const buttonInfo: ButtonInfoModel[] = [
  {
    index: 0,
    img: $r('app.media.mi_ic_home'),
    selectImg: $r('app.media.ic_product_normal'),
    title: '首页'
  },
  {
    index: 1,
    img: $r('app.media.ic_normal'),
    selectImg: $r('app.media.ic_product_normal'),
    title: '保障'
  },
  {
    index: 2,
    img: $r('app.media.shopping_cart'),
    selectImg: $r('app.media.ic_normal'),
    title: '服务'
  },
  {
    index: 3,
    img: $r('app.media.ic_user_portrait'),
    selectImg: $r('app.media.ic_user_portrait'),
    title: '我的'
  }
];

/**
 * Binds data to components and provides interfaces.
 */
export class MainViewModel {


  /**
   * Get data of the first grid.
   *
   * @return {Array<PageResource>} firstGridData.
   */
  getFirstGridData(): Array<ItemData2> {
    let gridFirstData: ItemData2[] = [
      new ItemData2($r('app.string.car_wash'), $r('app.media.xc')),
      new ItemData2($r('app.string.seat_selection'), $r("app.media.xzgy")),
      new ItemData2($r('app.string.maintenance_service'), $r('app.media.byfw')),
      new ItemData2($r('app.string.supplemental_registration'), $r('app.media.blsp')),
    ];
    return gridFirstData;
  }

  /**
   * Get data of the first grid.
   *
   * @return {Array<PageResource>} firstGridData.
   */
  getSecondGridData(): Array<ItemData2> {
    let secondGridData: ItemData2[] = [
      new ItemData2($r('app.string.policy_change'), $r('app.media.bdbg')),
      new ItemData2($r('app.string.check_insurance_policies'), $r('app.media.cbd')),
      new ItemData2($r('app.string.financial_investment'), $r('app.media.lctz')),
      new ItemData2($r('app.string.insurance_direct_contract'), $r('app.media.bxzg')),
      new ItemData2($r('app.string.apply_for_compensation'), $r('app.media.blp')),
      new ItemData2($r('app.string.receipt_sign'), $r('app.media.hzqs')),
      new ItemData2($r('app.string.online_retirement'), $r('app.media.zxtb')),
      new ItemData2($r('app.string.additional_insurance_renewal'), $r('app.media.fjxxb')),
      new ItemData2($r('app.string.car_insurance_service'), $r('app.media.nxfw')),
      new ItemData2($r('app.string.life_insurance_renewal'), $r('app.media.rsxxb')),
      new ItemData2($r('app.string.self_service_renewal'), $r('app.media.zzxb')),
      new ItemData2($r('app.string.new_citizen'), $r('app.media.xsm')),
      new ItemData2($r('app.string.foreigner'), $r('app.media.foreigner')),
      new ItemData2($r('app.string.insurance_loan_repayment'), $r('app.media.bddhk')),
      new ItemData2($r('app.string.guaranteed_e_loan'), $r('app.media.bed')),
    ];
    return secondGridData;
  }


  /**
   * Get data of the third grid.
   *
   * @return {Array<PageResource>} secondGridData.
   */
  getThirdGridData(): Array<ItemData2> {
    let thirdGridData: ItemData2[] = [
      new ItemData2($r('app.string.car_insurance_fee_calculation'), $r('app.media.cxsf')),
      new ItemData2($r('app.string.road_rescue'), $r('app.media.dljy')),
      new ItemData2($r('app.string.vehicle_replacement'), $r('app.media.czh')),
      new ItemData2($r('app.string.one_click_refueling'), $r('app.media.yjjy')),
      new ItemData2($r('app.string.car_insurance_renewal'), $r('app.media.cxxb')),
      new ItemData2($r('app.string.reserved_parking_space'), $r('app.media.yycw')),
    ];
    return thirdGridData;
  }

  getFourGridData(): Array<ItemData2> {
    let fourGridData: ItemData2[] = [
      new ItemData2($r('app.string.online_customer_service'), $r('app.media.zxkf')),
      new ItemData2($r('app.string.invoice_query'), $r('app.media.fpcx')),
      new ItemData2($r('app.string.bonus_notice'), $r('app.media.hltzs')),
      new ItemData2($r('app.string.car_maintenance_account_book'), $r('app.media.yczb')),
      new ItemData2($r('app.string.outlet_service'), $r('app.media.wdfw')),
      new ItemData2($r('app.string.account_query'), $r('app.media.bdbg')),
      new ItemData2($r('app.string.feedback'), $r('app.media.cbd')),
      new ItemData2($r('app.string.help_center'), $r('app.media.lctz')),
      new ItemData2($r('app.string.online_return_visit'), $r('app.media.bxzg')),
      new ItemData2($r('app.string.benefit_claim'), $r('app.media.blp')),
      new ItemData2($r('app.string.change_agent'), $r('app.media.hzqs')),
      new ItemData2($r('app.string.survival_authentication'), $r('app.media.zxtb')),
      new ItemData2($r('app.string.version_update'), $r('app.media.fjxxb')),
      new ItemData2($r('app.string.order_payment'), $r('app.media.nxfw')),
      new ItemData2($r('app.string.universal_report'), $r('app.media.rsxxb')),
      new ItemData2($r('app.string.insurance_price_announcement'), $r('app.media.zzxb')),
      new ItemData2($r('app.string.public_information_disclosure'), $r('app.media.xsm')),
    ];
    return fourGridData;
  }


}

export default new MainViewModel();