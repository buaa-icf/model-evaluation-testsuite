export default class AccountInfo {
  id: number = -1;
  account: string = '';
  phone: string = '';
  password: string = '';
}

export class RouterParams {
  type: string;

  constructor(str: string) {
    this.type = str
  }
}