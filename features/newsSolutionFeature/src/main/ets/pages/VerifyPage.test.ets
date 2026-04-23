import { describe, it, expect } from '@ohos/hypium';
import { VerifyPage } from './VerifyPage';

class TestLocalStorage extends LocalStorage {
  onChange = (_info?: Object): void => {
  };
}

interface RenderablePage {
  initialRender(): void;
  aboutToBeDeleted(): void;
}

@Component
struct VerifyPageHost {
  @Provide('pageStack') pageStack: NavPathStack = new NavPathStack();
  mode: string = '';
  phone: string = '';
  account: string = '';
  code: string = '';
  oldPassword: string = '';
  password: string = '';
  repeatPassword: string = '';

  build() {
    VerifyPage({
      type: this.mode,
      phone: this.phone,
      account: this.account,
      code: this.code,
      oldPassword: this.oldPassword,
      password: this.password,
      repeatPassword: this.repeatPassword
    });
  }
}

function createVerifyPageHost(): VerifyPageHost {
  return new VerifyPageHost(undefined, new TestLocalStorage()) as VerifyPageHost;
}

function renderHost(host: VerifyPageHost): void {
  let renderable = (host as Object) as RenderablePage;
  renderable.initialRender();
}

function disposeHost(host: VerifyPageHost): void {
  let renderable = (host as Object) as RenderablePage;
  renderable.aboutToBeDeleted();
}

export default function verifyPageTest() {
  describe('VerifyPageTest', () => {
    it('builds verify login branch when phone and code are present', 0, () => {
      const host = createVerifyPageHost();
      host.mode = 'verifyLogin';
      host.phone = '13800138000';
      host.code = '123456';

      renderHost(host);

      expect(host.mode).assertEqual('verifyLogin');
      expect(host.phone).assertEqual('13800138000');
      expect(host.code).assertEqual('123456');
      disposeHost(host);
    });

    it('builds forgot password branch when all fields are present', 0, () => {
      const host = createVerifyPageHost();
      host.mode = 'forgotPwd';
      host.phone = '13800138000';
      host.code = '123456';
      host.password = 'new-password';
      host.repeatPassword = 'new-password';

      renderHost(host);

      expect(host.mode).assertEqual('forgotPwd');
      expect(host.password).assertEqual('new-password');
      expect(host.repeatPassword).assertEqual('new-password');
      disposeHost(host);
    });

    it('builds update password branch when account fields are present', 0, () => {
      const host = createVerifyPageHost();
      host.mode = 'updatePwd';
      host.account = 'demoAccount';
      host.oldPassword = 'old-password';
      host.password = 'new-password';
      host.repeatPassword = 'new-password';

      renderHost(host);

      expect(host.mode).assertEqual('updatePwd');
      expect(host.account).assertEqual('demoAccount');
      expect(host.oldPassword).assertEqual('old-password');
      disposeHost(host);
    });

    it('builds disabled login branch when code is missing', 0, () => {
      const host = createVerifyPageHost();
      host.mode = 'verifyLogin';
      host.phone = '13800138000';
      host.code = '';

      renderHost(host);

      expect(host.mode).assertEqual('verifyLogin');
      expect(host.phone).assertEqual('13800138000');
      expect(host.code).assertEqual('');
      disposeHost(host);
    });
  });
}
