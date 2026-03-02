# model-evaluation-testsuite

## 功能概述
本工程基于HarmonyOS多feature架构，集成图片处理、运动健康、旅游园区、出行方案、资讯聚合等示例功能，用于评估第三方模型在鸿蒙场景的工程化与Agentic能力。核心价值在于：以真实多模块项目验证模型的代码理解、跨模块协作、规范遵循、构建发布与质量保障能力，为实际落地提供可度量、可复用的工程基线。

- features/：业务模块集合目录；每个子目录为独立 feature，可单独构建与验证

- 项目定位：面向多feature的HarmonyOS示例工程，用于验证模型在真实项目中的理解、重构与发布能力，覆盖UIAbility导航、服务卡片扩展与跨端流转等场景

- 核心功能：以目录级入口与统一编码规范为基础，构建 feature 可独立编译、可增量集成的工程形态；通过公共 common 层复用日志、样式、网络与数据源

- 协作机制：所有模块以 index.ets 暴露 API，pages→components→utils/viewmodel 的依赖自上而下，避免循环引用；跨模块协作通过目录级入口完成，降低耦合

## 架构设计
```mermaid
flowchart TB
    Entry[entry: 应用入口/UIAbility] --> Product[product: 产品配置/打包发布]
    Entry --> Features
    subgraph Features
      F1[pictureFeature]:::f
      F2[pregnancyHealthFeature]:::f
      F3[sportsHealthFeature]:::f
      F4[touristParkFeature]:::f
      F5[travelSolutionFeature]:::f
      F6[newsSolutionFeature]:::f
      F7[foodFeature]:::f
      F8[harmonyMusicFeature]:::f
      F9[multiShoppingFeature]:::f
      F10[lifeFeature]:::f
      F11[educationFeature]:::f
      F12[insuranceFeature]:::f
      F13[integrateOfficeFeature]:::f
    end
    classDef f fill:#E6F7FF,stroke:#1890ff,stroke-width:1px
```

## 编码规范
- Stage模型术语统一：UIAbility用于承载页面与交互，ExtensionAbility用于卡片/输入法等扩展场景；统一在 ets 目录下按组件（components）、页面（pages）、工具（utils）、数据模型（models/viewmodel）、常量（constants）进行分层组织
- 目录级入口规范：每个子目录提供 index.ets 聚合导出，禁止跨模块深层路径引用（如 ../featureX/pages/Y），从目录级入口导入提升可维护性与可替换性
- 资源与国际化规范：图片/图标/国际化规范置于 resources，字符串键采用“模块前缀.语义”，如 travel.route_plan_title；保持 zh_CN 与 en_US 双语键同步
- 版本与依赖：HAR/HSP 采用语义化版本管理，公共库通过 ~ 或 ^ 约束次版本更新；各 feature 的最小 API Level 根据所用 Kit 能力声明

## Feature汇总

| 模块 | 简介 | 可独立编译 |
| --- | --- | --- |
| pictureFeature | 图片裁剪/拼接/拍摄与VIP购买 | 是 |
| pregnancyHealthFeature | 孕育健康社圈与工具 | 是 |
| sportsHealthFeature | 运动健康与设备连接示例 | 是 |
| touristParkFeature | 园区游览、地图与服务 | 是 |
| travelSolutionFeature | 出行方案、城市码与路线 | 是 |
| newsSolutionFeature | 资讯聚合/视频/直播 | 是 |
| foodFeature | 外卖点餐/地图商铺 | 是 |
| harmonyMusicFeature | 音乐播放与收藏 | 是 |
| multiShoppingFeature | 多端电商与个人中心 | 是 |
| lifeFeature | 生活政务/办公办理 | 是 |
| educationFeature | 在线培训/课程考试 | 是 |
| insuranceFeature | 保险业务首页与服务 | 是 |
| integrateOfficeFeature | 办公邮件消息集成 | 是 |

## 优势亮点
- 性能：统一目录级入口与按需导出，减少编译与加载开销
- 安全：遵循Kit权限申请与最小授权原则，日志封装避免泄露
- 可维护性：feature分层清晰、index聚合导出、统一规范与CI校验
- 可扩展性：HAR/HSP版本化依赖，feature可独立编译与增量集成
- 原生能力：基于UIAbility/ExtensionAbility与分布式流转/地图等Kit
