import UIAbility from '@ohos.app.ability.UIAbility';
import window from '@ohos.window';
import { AbilityConstant, Want } from '@kit.AbilityKit';

export default class EducationFeatureAbility extends UIAbility {
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    console.info('EducationFeatureAbility onCreate');
  }

  onDestroy(): void {
    console.info('EducationFeatureAbility onDestroy');
  }

  onWindowStageCreate(windowStage: window.WindowStage): void {
    console.info('EducationFeatureAbility onWindowStageCreate');
    windowStage.loadContent('pages/Index', (err) => {
      if (err.code) {
        console.error('Failed to load the content. Cause: ' + JSON.stringify(err));
        return;
      }
      console.info('Succeeded in loading the content.');
    });
  }

  onWindowStageDestroy(): void {
    console.info('EducationFeatureAbility onWindowStageDestroy');
  }

  onForeground(): void {
    console.info('EducationFeatureAbility onForeground');
  }

  onBackground(): void {
    console.info('EducationFeatureAbility onBackground');
  }
}
