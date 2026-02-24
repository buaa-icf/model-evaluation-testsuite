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

import ItemData from './ItemData';

/**
 * Binds data to components and provides interfaces.
 */
export class MainViewModel {


  /**
   * Get data of the first grid.
   *
   * @return {Array<PageResource>} firstGridData.
   */
  getFirstGridData(): Array<ItemData> {
    let gridFirstData: ItemData[] = [
      new ItemData($r('app.string.car_wash'), $r('app.media.xc')),
      new ItemData($r('app.string.seat_selection'), $r("app.media.xzgy")),
      new ItemData($r('app.string.maintenance_service'), $r('app.media.byfw')),
      new ItemData($r('app.string.supplemental_registration'), $r('app.media.blsp')),
    ];
    return gridFirstData;
  }

  /**
   * Get data of the first grid.
   *
   * @return {Array<PageResource>} firstGridData.
   */
  getSecondGridData(): Array<ItemData> {
    let secondGridData: ItemData[] = [
      new ItemData($r('app.string.policy_change'), $r('app.media.bdbg')),
      new ItemData($r('app.string.check_insurance_policies'), $r('app.media.cbd')),
      new ItemData($r('app.string.financial_investment'), $r('app.media.lctz')),
      new ItemData($r('app.string.insurance_direct_contract'), $r('app.media.bxzg')),
      new ItemData($r('app.string.apply_for_compensation'), $r('app.media.blp')),
      new ItemData($r('app.string.receipt_sign'), $r('app.media.hzqs')),
      new ItemData($r('app.string.online_retirement'), $r('app.media.zxtb')),
      new ItemData($r('app.string.additional_insurance_renewal'), $r('app.media.fjxxb')),
      new ItemData($r('app.string.car_insurance_service'), $r('app.media.nxfw')),
      new ItemData($r('app.string.life_insurance_renewal'), $r('app.media.rsxxb')),
      new ItemData($r('app.string.self_service_renewal'), $r('app.media.zzxb')),
      new ItemData($r('app.string.new_citizen'), $r('app.media.xsm')),
      new ItemData($r('app.string.foreigner'), $r('app.media.foreigner')),
      new ItemData($r('app.string.insurance_loan_repayment'), $r('app.media.bddhk')),
      new ItemData($r('app.string.guaranteed_e_loan'), $r('app.media.bed')),
    ];
    return secondGridData;
  }


  /**
   * Get data of the third grid.
   *
   * @return {Array<PageResource>} secondGridData.
   */
  getThirdGridData(): Array<ItemData> {
    let thirdGridData: ItemData[] = [
      new ItemData($r('app.string.car_insurance_fee_calculation'), $r('app.media.cxsf')),
      new ItemData($r('app.string.road_rescue'), $r('app.media.dljy')),
      new ItemData($r('app.string.vehicle_replacement'), $r('app.media.czh')),
      new ItemData($r('app.string.one_click_refueling'), $r('app.media.yjjy')),
      new ItemData($r('app.string.car_insurance_renewal'), $r('app.media.cxxb')),
      new ItemData($r('app.string.reserved_parking_space'), $r('app.media.yycw')),
    ];
    return thirdGridData;
  }

  getFourGridData(): Array<ItemData> {
    let fourGridData: ItemData[] = [
      new ItemData($r('app.string.online_customer_service'), $r('app.media.zxkf')),
      new ItemData($r('app.string.invoice_query'), $r('app.media.fpcx')),
      new ItemData($r('app.string.bonus_notice'), $r('app.media.hltzs')),
      new ItemData($r('app.string.car_maintenance_account_book'), $r('app.media.yczb')),
      new ItemData($r('app.string.outlet_service'), $r('app.media.wdfw')),
      new ItemData($r('app.string.account_query'), $r('app.media.bdbg')),
      new ItemData($r('app.string.feedback'), $r('app.media.cbd')),
      new ItemData($r('app.string.help_center'), $r('app.media.lctz')),
      new ItemData($r('app.string.online_return_visit'), $r('app.media.bxzg')),
      new ItemData($r('app.string.benefit_claim'), $r('app.media.blp')),
      new ItemData($r('app.string.change_agent'), $r('app.media.hzqs')),
      new ItemData($r('app.string.survival_authentication'), $r('app.media.zxtb')),
      new ItemData($r('app.string.version_update'), $r('app.media.fjxxb')),
      new ItemData($r('app.string.order_payment'), $r('app.media.nxfw')),
      new ItemData($r('app.string.universal_report'), $r('app.media.rsxxb')),
      new ItemData($r('app.string.insurance_price_announcement'), $r('app.media.zzxb')),
      new ItemData($r('app.string.public_information_disclosure'), $r('app.media.xsm')),
    ];
    return fourGridData;
  }


}

export default new MainViewModel();