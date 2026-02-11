import { common } from '@kit.AbilityKit';
import { BusinessError } from '@kit.BasicServicesKit';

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
        Text(this.message)
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .margin({ top: 30, bottom: 20 })

        Text('请选择要打开的模块:')
          .fontSize(16)
          .fontColor('#666666')
          .margin({ bottom: 10 })

        this.FeatureButton('Education (教育框架)', 'com.example.modletestcase', 'EducationFeatureAbility')
        this.FeatureButton('HarmonyMusic (音乐应用)', 'com.example.modletestcase', 'HarmonymusicfeatureAbility')
        this.FeatureButton('Food (美食应用)', 'com.example.modletestcase', 'FoodfeatureAbility')
        this.FeatureButton('InsuranceDemo (保险演示)', 'com.example.modletestcase', 'InsurancedemofeatureAbility')
        this.FeatureButton('MultiShopping (多平台购物)', 'com.example.modletestcase', 'MultishoppingfeatureAbility')
        this.FeatureButton('Life (生活框架)', 'com.example.modletestcase', 'LifefeatureAbility')

        this.FeatureButton('MYDemo (我的演示)', 'com.example.modletestcase', 'MydemofeatureAbility')
        this.FeatureButton('NewsSolution (新闻解决方案)', 'com.example.modletestcase', 'NewssolutionfeatureAbility')
        this.FeatureButton('Picture (图片应用)', 'com.example.modletestcase', 'PicturefeatureAbility')
        this.FeatureButton('SportsHealth (运动健康)', 'com.example.modletestcase', 'SportshealthfeatureAbility')
        this.FeatureButton('IntegratOffice (集成办公)', 'com.example.modletestcase', 'IntegratofficefeatureAbility')
        this.FeatureButton('TouristPark (旅游景点)', 'com.example.modletestcase', 'TouristparkfeatureAbility')

        this.FeatureButton('TravelSolution (旅行解决方案)', 'com.example.modletestcase', 'TravelsolutionfeatureAbility')
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 10, bottom: 10 })
    }
    .height('100%')
    .width('100%')
    .scrollBar(BarState.Auto)
    .backgroundColor('#F5F5F5')
  }
}