const fs = require('fs');
const path = require('path');

const modules = [
  'multishoppingfeature',
  'foodfeature',
  'mydemofeature',
  'harmonymusicfeature',
  'newssolutionfeature',
  'picturefeature',
  'insurancedemofeature',
  'sportshealthfeature',
  'integratofficefeature',
  'touristparkfeature',
  'lifefeature',
  'travelsolutionfeature'
];

modules.forEach(module => {
  const moduleFile = path.join(__dirname, module, 'src/main/module.json5');
  const moduleName = module.replace('feature', '');
  const abilityName = moduleName.charAt(0).toUpperCase() + moduleName.slice(1) + 'FeatureAbility';

  console.log(`Processing ${module}...`);

  if (!fs.existsSync(moduleFile)) {
    console.log(`  Skipping - module.json5 not at src/main/`);
    return;
  }

  const content = fs.readFileSync(moduleFile, 'utf8');
  let data;

  try {
    data = JSON.parse(content);
  } catch (e) {
    console.error(`  Error parsing ${module}:`, e.message);
    return;
  }

  let fixed = false;

  // Fix description and label references
  if (data.module && data.module.abilities) {
    data.module.abilities.forEach(ability => {
      if (ability.description === '$string:EntryAbility_desc') {
        ability.description = `$string:${abilityName}_desc`;
        fixed = true;
      }
      if (ability.label === '$string:EntryAbility_label') {
        ability.label = `$string:${abilityName}_label`;
        fixed = true;
      }
      // Fix action reference
      if (ability.skills) {
        ability.skills.forEach(skill => {
          if (skill.actions && skill.actions[0] === 'action.system.home') {
            skill.actions[0] = 'ohos.want.action.home';
            fixed = true;
          }
        });
      }
    });
  }

  if (fixed) {
    fs.writeFileSync(moduleFile, JSON.stringify(data, null, 2));
    console.log(`  Fixed ${module}`);
  } else {
    console.log(`  No changes needed for ${module}`);
  }
});

console.log('Done!');
