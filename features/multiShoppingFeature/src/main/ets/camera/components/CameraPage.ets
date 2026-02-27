import { abilityAccessCtrl, common } from '@kit.AbilityKit';
import { CustomScan } from './CustomScan';
import { CustomCamera } from './CustomCamera';
import { hilog } from '@kit.PerformanceAnalysisKit';

@Builder
export function CameraPageBuilder() {
  CameraPage();
}

@Component
export struct CameraPage {
  @State userGrant: boolean = false; // 是否已申请相机权限
  @State currentIndex: number = 0;
  @State @Watch('init') reinitScan: boolean = false;
  @State @Watch('init') reinitCamera: boolean = false;

  async aboutToAppear() {
    await this.init();
  }

  build() {
    NavDestination() {
      Stack() {
        Tabs() {
          TabContent() {
            CustomScan({
              userGrant: this.userGrant,
              tabNumber: this.currentIndex,
              reinit: this.reinitScan
            });
          }
          .tabBar(new SubTabBarStyle('扫码')
            .labelStyle({ unselectedColor: $r('app.color.sixty_alpha_white'), selectedColor: Color.White }));

          TabContent() {
            CustomCamera({ userGrant: this.userGrant, tabNumber: this.currentIndex, reinit: this.reinitCamera });
          }
          .tabBar(new SubTabBarStyle('识图')
            .labelStyle({ unselectedColor: $r('app.color.sixty_alpha_white'), selectedColor: Color.White }));
        }
        .barPosition(BarPosition.End)
        .onChange((index: number) => {
          this.currentIndex = index;
        });
      }
      .backgroundColor(Color.Black)
      .padding({ top: AppStorage.get<string>('topAvoid') || 0, bottom: AppStorage.get<string>('bottomAvoid') || 0 });
    }
    .hideTitleBar(true)
    .onShown(() => {
      if (this.currentIndex === 0) {
        this.reinitScan = !this.reinitScan;
      } else {
        this.reinitCamera = !this.reinitCamera;
      }
    });
  }

  async init() {
    await this.requestCameraPermission();
    if (!this.userGrant) {
      hilog.info(0x0000, 'CameraPage', 'no camera permission');
      return;
    }
  }

  async requestCameraPermission() {
    let context = this.getUIContext().getHostContext() as common.UIAbilityContext;
    let atManager = abilityAccessCtrl.createAtManager();
    try {
      let grantStatus = await atManager.requestPermissionsFromUser(context, ['ohos.permission.CAMERA']);
      if (grantStatus.authResults[0] === 0) {
        this.userGrant = true;
      }
    } catch (error) {
      hilog.error(0x0000, 'CameraPage', 'Error requesting camera permission: %{public}s', error);
    }

  }

  @Builder
  tabBar(text: string) {
    Text(text)
      .fontSize($r('app.float.middle_font_size'))
      .fontColor($r('app.color.eighty_alpha_white'));
  }
}