import UIAbility from '@ohos.app.ability.UIAbility';
import window from '@ohos.window';
import { AbilityConstant, Want } from '@kit.AbilityKit';

export default class FoodfeatureAbility extends UIAbility {
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    console.info('FoodfeatureAbility onCreate');
  }

  onDestroy(): void {
    console.info('FoodfeatureAbility onDestroy');
  }

  onWindowStageCreate(windowStage: window.WindowStage): void {
    console.info('FoodfeatureAbility onWindowStageCreate');
    windowStage.loadContent('pages/Index', (err) => {
      if (err.code) {
        console.error('Failed to load the content. Cause: ' + JSON.stringify(err));
        return;
      }
      console.info('Succeeded in loading the content.');
    });
  }

  onWindowStageDestroy(): void {
    console.info('FoodfeatureAbility onWindowStageDestroy');
  }

  onForeground(): void {
    console.info('FoodfeatureAbility onForeground');
  }

  onBackground(): void {
    console.info('FoodfeatureAbility onBackground');
  }
}
