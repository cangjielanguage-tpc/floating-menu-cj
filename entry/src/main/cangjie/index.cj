/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import floatingmenu4cj.*
import ohos.animator.*
import ohos.resource_manager.__GenerateResource__

@Entry
@Component
class EntryView {
    @State var message: String = "Hello"
    let arr =[0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
    let m1 = MenuInfo(0x4CAF50,"Custom theme", @r(app.media.theme))
    let m2 = MenuInfo(0x9C27B0,"Add Cart", @r(app.media.cart))

    func build() {


        Stack(Alignment.BottomEnd){
            Column() {
                List( space: 20, initialIndex: 0 ) {
                    ForEach(this.arr, itemGeneratorFunc: {item:Int64,_:Int64 =>
                            ListItem() {
                                Text("${item}")
                                .width(100.percent).height(100).fontSize(16)
                                .textAlign(TextAlign.Center).borderRadius(10).backgroundColor(0xFFFFFF)
                            }
                            })
                }.id("list")
                .listDirection(Axis.Vertical) // 排列方向
                .scrollBar(BarState.Off)
                //.friction(0.6)
                .divider(strokeWidth: 2.px, color: Color(0xFFFFFF), startMargin: 20.px, endMargin: 20.px) // 每行之间的分界线
                .edgeEffect(EdgeEffect.Spring) // 边缘效果设置为Spring
                .onScrollIndex({firstIndex: Int32, lastIndex: Int32 =>
                        BaseLog.info("first" + firstIndex.toString())
                        BaseLog.info("last" + lastIndex.toString())
                      })
                .width(90.percent)

                Text(message)
                }
            .width(100.percent)
            .height(100.percent)
            .backgroundColor(0xDCDCDC)
            .padding(top: 5.px)

            FloatingMenuView(
                onMenuClick: { item: MenuInfo => message = "1111111111111"},
                menuInfo: [m1, m2],
                mainBackground: 0xdb4437,
                mainSize: 48.px.value,
                menuSize: 48.px.value,
                direction: "V",
                titleSize: 16.px.value,
                titleColor: 0x999999,
                mainNormalIcon: @r(app.media.add),
                mainCloseIcon: @r(app.media.add),
                degree: 90,
                )
        }
    }
}
