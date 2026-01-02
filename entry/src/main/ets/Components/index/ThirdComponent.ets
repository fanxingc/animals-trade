import { Goods } from "../../models/Goods"
import { router } from "@kit.ArkUI"
import { SecondComponent } from "./SecondComponent"
import { getGoodsDataApi  } from "../../api/home"
import { GoodsList } from "../../models/Homedata"
import { FirstComponent } from "./FirstComponent"
import { test } from "../../api/api"


@Component
export struct ThirdComponent{

  @State GoodsDataList: GoodsList = []



  getGoodsDataList = async () => {
   this.GoodsDataList = await getGoodsDataApi()
    // console.log(JSON.string ify(this.GoodsDataList))
  }

  aboutToAppear(): void {
    this.getGoodsDataList()

  }

  @Link goodsItemList:Goods[]
  build() {
      //FirstComponent()

      List() {
        ListItem(){
          List(){
            ListItem(){
              FirstComponent()
            }
          }
        }
        ListItem() {
          Row({ space: 5 }) {
            List() {
              ListItem() {
                SecondComponent()
              }.width(480)

              ListItemGroup() {
                ForEach(
                  this.goodsItemList,
                  (item: Goods) => {
                    ListItem() {
                      Column() {
                        Column() {
                          Image(item.image)
                            .width('98%')
                            .height('98%')
                            .borderRadius(10)
                            .interpolation(ImageInterpolation.High)
                            .margin({ left: 5, right: 5, top: 2 })
                        }
                        .width('100%').height('68%')
                        .backgroundColor('#ffe9e9e9')
                        .borderRadius(10)

                        Column() {
                          //品种
                          Row() {
                            Row() {
                              Text(item.name)
                                .margin({ left: 7 })
                                .fontSize(20)
                                .fontWeight(FontWeight.Medium)
                            }
                            .width('60%')
                            .height('100%')

                            //.backgroundColor('#ff96d071')

                            //用户
                            Row() {
                              Image(item.avatar)
                                .margin({ left: 5 })
                                .height(12)
                                .width(12)
                              Text(item.owner)
                                .fontColor('#ff7e7e7e')
                                .fontSize(7)
                                .margin({ left: 4, top: 5 })
                            }
                            .width('40%')
                            .height('100%')

                            //.backgroundColor('#ff399f6f')
                          }
                          .alignItems(VerticalAlign.Bottom)
                          .width('100%')
                          .height('45%')

                          //.backgroundColor('#837438')
                          //数量重量
                          Row() {
                            Column() {
                              Row() {
                                Text('重量: ')
                                  .margin({ left: 9 })
                                  .fontSize(8)
                                  .fontColor('#ff7e7e7e')
                                Text(item.weight)
                                  .fontSize(9)
                                  .fontColor('#ff7e7e7e')
                                Text(' 斤')
                                  .fontSize(8)
                                  .fontColor('#ff7e7e7e')
                              }
                              .width('100%')
                              .height('50%')
                              .alignItems(VerticalAlign.Center)

                              //.backgroundColor('#249424')
                              Row() {
                                Text('数量: ')
                                  .margin({ left: 9 })
                                  .fontSize(8)
                                  .fontColor('#ff7e7e7e')
                                Text(item.count)
                                  .fontSize(9)
                                  .fontColor('#ff7e7e7e')
                                Text('')
                                  .fontSize(8)
                                  .fontColor('#ff7e7e7e')
                              }
                              .alignItems(VerticalAlign.Top)
                              .width('100%')
                              .height('50%')
                            }
                            .height('100%')
                            .width('60%')

                            //.backgroundColor('#938427')

                            //价格
                            Row() {
                              Row() {
                                Text('￥')
                                  .margin({ right: 10 })
                                  .fontSize(20)
                                  .fontWeight(FontWeight.Bolder)
                                  .fontColor('#ffff0000')
                              }
                              .width('25%')
                              .height('100%')

                              //.backgroundColor('#329423')
                              Row() {
                                Text(String(item.price))
                                  .fontSize(22)
                                  .fontWeight(FontWeight.Bolder)
                                  .fontColor('#ffff0000')
                              }
                              .justifyContent(FlexAlign.End)
                              .alignItems(VerticalAlign.Center)
                              .width('43%')
                              .height('100%')

                              //.backgroundColor('#938198')
                              Column() {
                                Text('/斤')
                                  .fontSize(8)
                                  .fontColor('#ff7e7e7e')
                                  .margin({ bottom: 10 })
                              }
                              .justifyContent(FlexAlign.End)
                              .width('18%')
                              .height('100%')
                            }
                            //.backgroundColor('#394829')
                            .width('40%')
                            .height('100%')

                          }
                          //.backgroundColor('#984324')
                          .width('100%')
                          .height('55%')
                        }
                        .width('100%')
                        .height('32%')
                        .justifyContent(FlexAlign.Start)
                        .backgroundColor('#FFFFFF')
                        .borderRadius(10)
                      }
                      .width('90%')
                      .height(200)
                      .margin(10)
                      .shadow({ radius: 5, color: '#ffef8813' })
                      .borderRadius(10)
                      .backgroundColor('#FFFFFF')
                      .onClick(() => {
                        //console.log('11111')
                        router.pushUrl({ url: item.url })
                      })
                    }
                  }
                )
              }

            }
            .lanes(2)
            .width('100%')
            .scrollBar(BarState.Off)
          }
          // .linearGradient({
          //   angle: 180,
          //   colors: [[0xffb9f148, 0.0], [0xFFFFFF, 0.1], [0xFFFFFF, 1.0]]
          // })
        }
      }
      // .linearGradient({
      //   angle: 180,
      //   colors: [[0xffb9f148, 0.0], [0xffb9f148, 0.3], [0xFFFFFF, 1.0]]
      // })
      .width('100%')
      .height('86%')
  }
}