<div align="center">
<h1>FloatingMenu4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v2.0.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v1.1.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## 介绍

FloatingMenu4cj 一个OpenHarmony悬浮菜单组件 [FloatingActionButtonSpeedDial](https://github.com/leinardi/FloatingActionButtonSpeedDial) 的 Cangjie 移植版本，用于添加动画效果。

### 特性

- 高度可定制（标签、图标、水波纹、悬浮操作按钮和标签背景颜色等）
- 易于使用
- 即插即用

### 预览效果

<img src="./doc/image/floatingmenu.gif" width="50%"/>


## 软件架构

### 源码目录

```shell
├─AppScope
├─doc
├─entry
│  └─src
│      └─main
│          ├─cangjie
│          └─resources
├─floatingmenu4cj
│  └─src
│      └─main
│          ├─cangjie
│          │  └─src
│          └─resources
└─hvigor

```

- `AppScope` 全局资源存放目录和应用全局信息配置目录
- `doc` API文档和使用手册存放目录
- `entry` 工程模块 - 编译生成一个HAP
- `entry src` APP代码目录
- `entry src main` APP项目目录
- `entry src main cangjie` 仓颉代码目录
- `entry src main resources` 资源文件目录
- `` 工程模块 - 编译生成一个har包
- `floatingmenu4cj src` 模块代码目录
- `floatingmenu4cj src main` 模块项目目录
- `floatingmenu4cj src main cangjie` 仓颉代码目录
- `floatingmenu4cj src main resources` 资源文件目录
- `hvigor` 构建工具目录

### 接口说明

主要类和函数接口说明详见 [API](doc/feature_api.md)

## 使用说明

### 编译构建

1. 通过module引入
    1. 克隆下载项目
    2. 将library模块拷贝到应用项目下
    3. 修改自身应用 entry 下的 oh-package.json5 文件，在 dependencies 字段添加 "floatingmenu4cj": "file:../floatingmenu4cj"
       ```json
       {
          "name": "entry",
          "version": "1.0.0",
          "description": "Please describe the basic information.",
          "main": "",
          "author": "",
          "license": "",
         "dependencies": {
             "floatingmenu4cj": "file:../floatingmenu4cj"
         }
       }
       ```
    4. 修改自身应用 entry/src/main/cangjie 下的 cjpm.toml 文件，在 [dependencies] 字段下添加
        ``` toml
        [dependencies.floatingmenu4cj]
          path = "../../../../floatingmenu4cj/src/main/cangjie"
          version = "1.0.0"
        ```
       toml变为
        ``` toml
        [dependencies]
          [dependencies.cj_res_entry]
            path = "./cj_res"
            version = "1.0.0"
          [dependencies.floatingmenu4cj]
            path = "../../../../floatingmenu4cj/src/main/cangjie"
            version = "1.0.0"
        ```
    5. 在项目中使用 import floatingmenu4cj.* 引用该项目
       ```cangjie
       import floatingmenu4cj.*
       ```
### 功能示例
```cangjie
@Entry
@Component
class EntryView {
    @State var message: String = "Hello"
    let arr =[0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
    let m1 = MenuInfo(0x4CAF50,"Custom theme", @rawfile("theme.png"))
    let m2 = MenuInfo(0x9C27B0,"Add Cart", @rawfile("cart.png"))

    func build() {
        FloatingMenuView(
            onMenuClick: { item: MenuInfo => message = "1111111111111"},
            menuInfo: [m1, m2],
            mainBackground: 0xdb4437,
            mainSize: 48.px.value,
            menuSize: 48.px.value,
            direction: "V",
            titleSize: 16.px.value,
            titleColor: 0x999999,
            mainNormalIcon: @rawfile("add.png"),
            mainCloseIcon: @rawfile("add.png"),
            degree: 90,
        )
    }
}
```
详细例子参考[domo](./entry/src/main/cangjie/src/index.cj)
#### 接口及属性

| **属性**                   | **必填** | **说明**                        |
|--------------------------| :------: |-------------------------------|
| onMenuClick: (MenuInfo) -> Unit |    否    | 菜单被点击的事件回调                    |
| mainNormalIcon: CJResource |    是    | 主菜单中心位置的正常时的图片资源              |
| mainCloseIcon: CJResource |    是    | 主菜单中心位置的关闭时的图片资源              |
| mainBackground: UInt32    |    否    | 主菜单背景色，默认#db4437（十六进制颜色值）     |
| mainSize: Float64        |    否    | 主菜单大小，默认48px（使用.px.value单位）   |
| menuSize: Float64        |    否    | 展示的菜单大小，默认48px（使用.px.value单位） |
| menuInfo: Array<MenuInfo> |    是    | 菜单信息                          |
| menuSpace: Float64       |    否    | 菜单间隔，默认10px（使用.px.value单位）    |
| direction: String        |    否    | 展示方向，默认"V"（垂直）                 |
| titleSize: Float64       |    否    | 菜单标题文字大小，默认16px（使用.px.value单位） |
| titleColor: UInt32       |    否    | 菜单标题文字颜色，默认#999999（十六进制颜色值）   |
| degree: Int64           |    否    | 主菜单展开的旋转角度，默认90               |


## 约束与限制

在下述版本验证通过：

| 编号 | 依赖构建工具                                       | 版本号       |
|----|----------------------------------------------|-----------|
| 1  | **DevEco Studio**                            | 6.1.1.280 |
| 2  | **cjc**                                      | v1.1.3    |
| 3  | **DevEco Studio-Cangjie Plugin 6.1.1 Beta1** | 6.1.1.280 |
| 4  | **compatibility-sdk-6.1.1.280**              | 6.1.1.280 |

## 开源协议

本项目基于 [Apache License 2.0](./LICENSE) ，请自由的享受和参与开源。

## 参与贡献

欢迎给我们提交PR，欢迎给我们提交Issue，欢迎参与任何形式的贡献。
