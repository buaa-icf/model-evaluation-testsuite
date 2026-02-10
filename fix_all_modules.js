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

// 辅助函数：将字符串转换为大驼峰
function toPascalCase(str) {
  return str.charAt(0).toUpperCase() + str.slice(1);
}

modules.forEach(module => {
  const moduleFile = path.join(__dirname, module, 'src/main/module.json5');
  const moduleName = module.replace('feature', '');
  const abilityName = moduleName.charAt(0).toUpperCase() + moduleName.slice(1) + 'FeatureAbility';

  console.log(`Processing ${module}...`);

  if (!fs.existsSync(moduleFile)) {
    console.log(`  module.json5 not found at expected location`);
    return;
  }

  let content;
  try {
    content = fs.readFileSync(moduleFile, 'utf8');
  } catch (e) {
    console.error(`  Error reading file:`, e.message);
    return;
  }

  // 修复所有错误的引用
  content = content
    // 修复description引用（使用正确的Ability名称）
    .replace(/"description": "\$string:EducationFeatureAbility_desc"/g, `"description": "$string:${abilityName}_desc"`)
    .replace(/"description": "\$string:FoodfeatureAbility_desc"/g, `"description": "$string:${abilityName}_desc"`)
    .replace(/"description": "\$string:MydemofeatureAbility_desc"/g, `"description": "$string:${abilityName}_desc"`)
    .replace(/"description": "\$string:HarmonymusicfeatureAbility_desc"/g, `"description": "$string:${abilityName}_desc"`)
    .replace(/"description": "\$string:NewssolutionfeatureAbility_desc"/g, `"description": "$string:${abilityName}_desc"`)
    .replace(/"description": "\$string:PicturefeatureAbility_desc"/g, `"description": "$string:${abilityName}_desc"`)
    .replace(/"description": "\$string:InsurancedemofeatureAbility_desc"/g, `"description": "$string:${abilityName}_desc"`)
    .replace(/"description": "\$string:SportshealthfeatureAbility_desc"/g, `"description": "$string:${abilityName}_desc"`)
    .replace(/"description": "\$string:IntegratofficefeatureAbility_desc"/g, `"description": "$string:${abilityName}_desc"`)
    .replace(/"description": "\$string:TouristparkfeatureAbility_desc"/g, `"description": "$string:${abilityName}_desc"`)
    .replace(/"description": "\$string:LifefeatureAbility_desc"/g, `"description": "$string:${abilityName}_desc"`)
    .replace(/"description": "\$string:TravelsolutionfeatureAbility_desc"/g, `"description": "$string:${abilityName}_desc"`)
    // 修复label引用
    .replace(/"label": "\$string:EducationFeatureAbility_label"/g, `"label": "$string:${abilityName}_label"`)
    .replace(/"label": "\$string:FoodfeatureAbility_label"/g, `"label": "$string:${abilityName}_label"`)
    .replace(/"label": "\$string:MydemofeatureAbility_label"/g, `"label": "$string:${abilityName}_label"`)
    .replace(/"label": "\$string:HarmonymusicfeatureAbility_label"/g, `"label": "$string:${abilityName}_label"`)
    .replace(/"label": "\$string:NewssolutionfeatureAbility_label"/g, `"label": "$string:${abilityName}_label"`)
    .replace(/"label": "\$string:PicturefeatureAbility_label"/g, `"label": "$string:${abilityName}_label"`)
    .replace(/"label": "\$string:InsurancedemofeatureAbility_label"/g, `"label": "$string:${abilityName}_label"`)
    .replace(/"label": "\$string:SportshealthfeatureAbility_label"/g, `"label": "$string:${abilityName}_label"`)
    .replace(/"label": "\$string:IntegratofficefeatureAbility_label"/g, `"label": "$string:${abilityName}_label"`)
    .replace(/"label": "\$string:TouristparkfeatureAbility_label"/g, `"label": "$string:${abilityName}_label"`)
    .replace(/"label": "\$string:LifefeatureAbility_label"/g, `"label": "$string:${abilityName}_label"`)
    .replace(/"label": "\$string:TravelsolutionfeatureAbility_label"/g, `"label": "$string:${abilityName}_label"`)
    // 修复mainElement引用
    .replace(/"mainElement": "EducationFeatureAbility"/g, `"mainElement": "${abilityName}"`)
    .replace(/"mainElement": "FoodfeatureAbility"/g, `"mainElement": "${abilityName}"`)
    .replace(/"mainElement": "MydemofeatureAbility"/g, `"mainElement": "${abilityName}"`)
    .replace(/"mainElement": "HarmonymusicfeatureAbility"/g, `"mainElement": "${abilityName}"`)
    .replace(/"mainElement": "NewssolutionfeatureAbility"/g, `"mainElement": "${abilityName}"`)
    .replace(/"mainElement": "PicturefeatureAbility"/g, `"mainElement": "${abilityName}"`)
    .replace(/"mainElement": "InsurancedemofeatureAbility"/g, `"mainElement": "${abilityName}"`)
    .replace(/"mainElement": "SportshealthfeatureAbility"/g, `"mainElement": "${abilityName}"`)
    .replace(/"mainElement": "IntegratofficefeatureAbility"/g, `"mainElement": "${abilityName}"`)
    .replace(/"mainElement": "TouristparkfeatureAbility"/g, `"mainElement": "${abilityName}"`)
    .replace(/"mainElement": "LifefeatureAbility"/g, `"mainElement": "${abilityName}"`)
    .replace(/"mainElement": "TravelsolutionfeatureAbility"/g, `"mainElement": "${abilityName}"`)
    // 修复ability name
    .replace(/"name": "FoodfeatureAbility"/g, `"name": "${abilityName}"`)
    .replace(/"name": "MydemofeatureAbility"/g, `"name": "${abilityName}"`)
    .replace(/"name": "HarmonymusicfeatureAbility"/g, `"name": "${abilityName}"`)
    .replace(/"name": "NewssolutionfeatureAbility"/g, `"name": "${abilityName}"`)
    .replace(/"name": "PicturefeatureAbility"/g, `"name": "${abilityName}"`)
    .replace(/"name": "InsurancedemofeatureAbility"/g, `"name": "${abilityName}"`)
    .replace(/"name": "SportshealthfeatureAbility"/g, `"name": "${abilityName}"`)
    .replace(/"name": "IntegratofficefeatureAbility"/g, `"name": "${abilityName}"`)
    .replace(/"name": "TouristparkfeatureAbility"/g, `"name": "${abilityName}"`)
    .replace(/"name": "LifefeatureAbility"/g, `"name": "${abilityName}"`)
    .replace(/"name": "TravelsolutionfeatureAbility"/g, `"name": "${abilityName}"`);

  if (content !== fs.readFileSync(moduleFile, 'utf8')) {
    fs.writeFileSync(moduleFile, content, 'utf8');
    console.log(`  Fixed ${module}`);
  } else {
    console.log(`  No changes for ${module}`);
  }
});

console.log('Done!');
