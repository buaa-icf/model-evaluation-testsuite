import { common } from '@kit.AbilityKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { Zones } from '../view/ZonesComponent';

@Entry
@Component
struct Index {
  @State message: string = 'HarmonyOS Multi-Module App';
  private abilityContext?: common.UIAbilityContext;

  aboutToAppear(): void {
    this.abilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext;
  }

  private jumpToFeature(bundleName: string, abilityName: string): void {
    if (!this.abilityContext) {
      console.error('无法获取 Ability 上下文');
      return;
    }
    this.abilityContext.startAbility({
      bundleName: bundleName,
      abilityName: abilityName
    }).then(() => {
      console.info(`成功启动 ${abilityName}`);
    }).catch((error: BusinessError) => {
      console.error(`启动失败，错误代码: ${error.code}, 详情: ${error.message}`);
    });
  }

  @Builder
  FeatureButton(name: string, moduleName: string, abilityName: string): void {
    Button(name)
      .width('90%')
      .height(50)
      .fontSize(18)
      .fontWeight(FontWeight.Medium)
      .margin({ bottom: 12 })
      .onClick(() => {
        this.jumpToFeature(moduleName, abilityName);
      })
  }

  build() {
    Scroll() {
      Column({ space: 16 }) {
        Zones()
       }
      .width('100%')
    }
    .height('100%')
    .width('100%')
    .scrollBar(BarState.Auto)
    .backgroundColor('#F5F5F5')
  }
}