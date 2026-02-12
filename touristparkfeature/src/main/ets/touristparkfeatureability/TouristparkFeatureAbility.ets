import UIAbility from '@ohos.app.ability.UIAbility';
import window from '@ohos.window';
import { AbilityConstant, Want } from '@kit.AbilityKit';

export default class TouristparkFeatureAbility extends UIAbility {
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    console.info('TouristparkFeatureAbility onCreate');
  }

  onDestroy(): void {
    console.info('TouristparkFeatureAbility onDestroy');
  }

  onWindowStageCreate(windowStage: window.WindowStage): void {
    console.info('TouristparkFeatureAbility onWindowStageCreate');
    windowStage.loadContent('pages/SplashPage', (err) => {
      if (err.code) {
        console.error('Failed to load the content. Cause: ' + JSON.stringify(err));
        return;
      }
      console.info('Succeeded in loading the content.');
    });
  }

  onWindowStageDestroy(): void {
    console.info('TouristparkFeatureAbility onWindowStageDestroy');
  }

  onForeground(): void {
    console.info('TouristparkFeatureAbility onForeground');
  }

  onBackground(): void {
    console.info('TouristparkFeatureAbility onBackground');
  }
}
