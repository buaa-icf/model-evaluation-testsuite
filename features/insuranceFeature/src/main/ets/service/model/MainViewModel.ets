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
      new ItemData($r('app.string.car_wash'), $r('app.media.car_wash')),
      new ItemData($r('app.string.seat_selection'), $r("app.media.seat_icon")),
      new ItemData($r('app.string.maintenance_service'), $r('app.media.maintenance_service')),
      new ItemData($r('app.string.supplemental_registration'), $r('app.media.supplemental_registration')),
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
      new ItemData($r('app.string.policy_change'), $r('app.media.policy_change')),
      new ItemData($r('app.string.check_insurance_policies'), $r('app.media.check_insurance_policies')),
      new ItemData($r('app.string.financial_investment'), $r('app.media.financial_investment')),
      new ItemData($r('app.string.insurance_direct_contract'), $r('app.media.insurance_direct_contract')),
      new ItemData($r('app.string.apply_for_compensation'), $r('app.media.apply_for_compensation')),
      new ItemData($r('app.string.receipt_sign'), $r('app.media.receipt_sign')),
      new ItemData($r('app.string.online_retirement'), $r('app.media.online_retirement')),
      new ItemData($r('app.string.additional_insurance_renewal'), $r('app.media.additional_insurance_renewal')),
      new ItemData($r('app.string.car_insurance_service'), $r('app.media.car_insurance_service')),
      new ItemData($r('app.string.life_insurance_renewal'), $r('app.media.life_insurance_renewal')),
      new ItemData($r('app.string.self_service_renewal'), $r('app.media.self_service_renewal')),
      new ItemData($r('app.string.new_citizen'), $r('app.media.new_citizen')),
      new ItemData($r('app.string.foreigner'), $r('app.media.foreigner')),
      new ItemData($r('app.string.insurance_loan_repayment'), $r('app.media.insurance_loan_repayment')),
      new ItemData($r('app.string.guaranteed_e_loan'), $r('app.media.guaranteed_e_loan')),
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
      new ItemData($r('app.string.car_insurance_fee_calculation'), $r('app.media.car_insurance_fee_calculation')),
      new ItemData($r('app.string.road_rescue'), $r('app.media.road_rescue')),
      new ItemData($r('app.string.vehicle_replacement'), $r('app.media.vehicle_replacement')),
      new ItemData($r('app.string.one_click_refueling'), $r('app.media.one_click_refueling')),
      new ItemData($r('app.string.car_insurance_renewal'), $r('app.media.car_insurance_renewal')),
      new ItemData($r('app.string.reserved_parking_space'), $r('app.media.reserved_parking_space')),
    ];
    return thirdGridData;
  }

  getFourGridData(): Array<ItemData> {
    let fourGridData: ItemData[] = [
      new ItemData($r('app.string.online_customer_service'), $r('app.media.online_customer_service')),
      new ItemData($r('app.string.invoice_query'), $r('app.media.invoice_query')),
      new ItemData($r('app.string.bonus_notice'), $r('app.media.bonus_notice')),
      new ItemData($r('app.string.car_maintenance_account_book'), $r('app.media.car_maintenance_account_book')),
      new ItemData($r('app.string.outlet_service'), $r('app.media.outlet_service')),
      new ItemData($r('app.string.account_query'), $r('app.media.policy_change')),
      new ItemData($r('app.string.feedback'), $r('app.media.check_insurance_policies')),
      new ItemData($r('app.string.help_center'), $r('app.media.financial_investment')),
      new ItemData($r('app.string.online_return_visit'), $r('app.media.insurance_direct_contract')),
      new ItemData($r('app.string.benefit_claim'), $r('app.media.apply_for_compensation')),
      new ItemData($r('app.string.change_agent'), $r('app.media.receipt_sign')),
      new ItemData($r('app.string.survival_authentication'), $r('app.media.online_retirement')),
      new ItemData($r('app.string.version_update'), $r('app.media.additional_insurance_renewal')),
      new ItemData($r('app.string.order_payment'), $r('app.media.car_insurance_service')),
      new ItemData($r('app.string.universal_report'), $r('app.media.life_insurance_renewal')),
      new ItemData($r('app.string.insurance_price_announcement'), $r('app.media.self_service_renewal')),
      new ItemData($r('app.string.public_information_disclosure'), $r('app.media.new_citizen')),
    ];
    return fourGridData;
  }
}

export default new MainViewModel();