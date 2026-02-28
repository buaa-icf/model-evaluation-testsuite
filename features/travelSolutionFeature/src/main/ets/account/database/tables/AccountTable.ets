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

import { relationalStore } from '@kit.ArkData';
import AccountInfo from '../../viewmodel/AccountInfo';
import { CommonConstants } from '../../../common';
import Rdb from '../Rdb';

export default class AccountTable {
  private context: Context | undefined = undefined;
  private accountTable = new Rdb(CommonConstants.ACCOUNT_TABLE.tableName, CommonConstants.ACCOUNT_TABLE.sqlCreate,
    CommonConstants.ACCOUNT_TABLE.columns, this.context);

  constructor(context: Context | undefined, callback: Function = () => {
  }) {
    this.context = context;
    this.accountTable = new Rdb(CommonConstants.ACCOUNT_TABLE.tableName, CommonConstants.ACCOUNT_TABLE.sqlCreate,
      CommonConstants.ACCOUNT_TABLE.columns, this.context);
    this.accountTable.getRdbStore(callback);
  }

  getRdbStore(callback: Function = () => {
  }) {
    this.accountTable.getRdbStore(callback);
  }

  insertData(account: AccountInfo, callback: Function) {
    const valueBucket: relationalStore.ValuesBucket = generateBucket(account);
    this.accountTable.insertData(valueBucket, callback);
  }

  deleteData(account: AccountInfo, callback: Function) {
    let predicates = new relationalStore.RdbPredicates(CommonConstants.ACCOUNT_TABLE.tableName);
    predicates.equalTo('id', account.id);
    this.accountTable.deleteData(predicates, callback);
  }

  updateData(account: AccountInfo, callback: Function) {
    const valueBucket: relationalStore.ValuesBucket = generateBucket(account);
    let predicates = new relationalStore.RdbPredicates(CommonConstants.ACCOUNT_TABLE.tableName);
    predicates.equalTo('id', account.id);
    this.accountTable.updateData(predicates, valueBucket, callback);
  }

  query(callback: Function) {
    let predicates = new relationalStore.RdbPredicates(CommonConstants.ACCOUNT_TABLE.tableName);

    this.accountTable.query(predicates, (resultSet: relationalStore.ResultSet) => {
      let count: number = resultSet.rowCount;
      if (count === 0 || typeof count === 'string') {
        callback([]);
      } else {
        resultSet.goToFirstRow();
        const RESULT: AccountInfo[] = [];
        for (let i = 0; i < count; i++) {
          let tmp: AccountInfo = {
            id: 0,
            account: '',
            phone: '',
            password: ''
          };
          try {
            tmp.id = resultSet.getDouble(resultSet.getColumnIndex('id'));
            tmp.account = resultSet.getString(resultSet.getColumnIndex('account'));
            tmp.phone = resultSet.getString(resultSet.getColumnIndex('phone'));
            tmp.password = resultSet.getString(resultSet.getColumnIndex('password'));
            RESULT[i] = tmp;
            resultSet.goToNextRow();
          } catch (error) {
            console.error('Error processing row data:', error);
          }
        }
        callback(RESULT);
      }
    });
  }
}

function generateBucket(account: AccountInfo): relationalStore.ValuesBucket {
  let obj: relationalStore.ValuesBucket = {};
  obj.account = account.account;
  obj.phone = account.phone;
  obj.password = account.password;
  return obj;
}
