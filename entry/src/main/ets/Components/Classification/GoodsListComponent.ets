import { Goods } from "../../models/Goods"
import { router } from "@kit.ArkUI"
import { ClassificationGoods } from "../../models/ClassificationGoods"

@Component
export struct GoodsListComponent {
  @Link goodsItemList1:ClassificationGoods[]
  @Link goodsItemList2:ClassificationGoods[]
  build() {
    List(){
      ListItem(){
        Column(){
          List(){
              ListItem(){
                Column(){
                  Text('热门品类')
                    .fontSize(25)
                    .fontWeight(FontWeight.Bold)

                }
                .width('100%')
                .alignItems(HorizontalAlign.Start)
                .justifyContent(FlexAlign.Center)
                .margin({left:5})
                //.backgroundColor('#923813')
              }
            ListItemGroup(){
              ForEach(
                this.goodsItemList1,
                (item:ClassificationGoods)=>{
                  ListItem(){
                    // Column(){
                    //   Column(){
                    //     Image(item.image)
                    //       .width('98%')
                    //       .height('98%')
                    //       .borderRadius(10)
                    //       .interpolation(ImageInterpolation.High)
                    //       .margin({left:5,right:5,top:2})
                    //   }
                    //   .width('100%').height('68%')
                    //   .backgroundColor('#ffe9e9e9')
                    //   .borderRadius(10)
                    //
                    //   Column(){
                    //     //品种
                    //     Row(){
                    //       Row(){
                    //         Text(item.name)
                    //           .margin({left:7})
                    //           .fontSize(20)
                    //           .fontWeight(FontWeight.Medium)
                    //       }
                    //       .width('60%')
                    //       .height('100%')
                    //       //.backgroundColor('#ff96d071')
                    //
                    //       //用户
                    //       Row(){
                    //         Image(item.avatar)
                    //           .margin({left:5})
                    //           .height(12)
                    //           .width(12)
                    //         Text(item.owner)
                    //           .fontColor('#ff7e7e7e')
                    //           .fontSize(7)
                    //           .margin({left:4,top:5})
                    //       }
                    //       .width('40%')
                    //       .height('100%')
                    //       //.backgroundColor('#ff399f6f')
                    //     }
                    //     .alignItems(VerticalAlign.Bottom)
                    //     .width('100%')
                    //     .height('45%')
                    //     //.backgroundColor('#837438')
                    //     //数量重量
                    //     Row(){
                    //       Column(){
                    //         Row(){
                    //           Text('重量: ')
                    //             .margin({left:9})
                    //             .fontSize(8)
                    //             .fontColor('#ff7e7e7e')
                    //           Text(item.weight)
                    //             .fontSize(9)
                    //             .fontColor('#ff7e7e7e')
                    //           Text(' 斤')
                    //             .fontSize(8)
                    //             .fontColor('#ff7e7e7e')
                    //         }
                    //         .width('100%')
                    //         .height('50%')
                    //         .alignItems(VerticalAlign.Center)
                    //         //.backgroundColor('#249424')
                    //         Row(){
                    //           Text('数量: ')
                    //             .margin({left:9})
                    //             .fontSize(8)
                    //             .fontColor('#ff7e7e7e')
                    //           Text(item.count)
                    //             .fontSize(9)
                    //             .fontColor('#ff7e7e7e')
                    //           Text('')
                    //             .fontSize(8)
                    //             .fontColor('#ff7e7e7e')
                    //         }
                    //         .alignItems(VerticalAlign.Top)
                    //         .width('100%')
                    //         .height('50%')
                    //       }
                    //       .height('100%')
                    //       .width('60%')
                    //       //.backgroundColor('#938427')
                    //
                    //       //价格
                    //       Row(){
                    //         Row(){
                    //           Text('￥')
                    //             .margin({right:10})
                    //             .fontSize(20)
                    //             .fontWeight(FontWeight.Bolder)
                    //             .fontColor('#ffff0000')
                    //         }
                    //         .width('25%')
                    //         .height('100%')
                    //         //.backgroundColor('#329423')
                    //         Row(){
                    //           Text(String(item.price))
                    //             .fontSize(22)
                    //             .fontWeight(FontWeight.Bolder)
                    //             .fontColor('#ffff0000')
                    //         }
                    //         .justifyContent(FlexAlign.End)
                    //         .alignItems(VerticalAlign.Center)
                    //         .width('43%')
                    //         .height('100%')
                    //         //.backgroundColor('#938198')
                    //         Column(){
                    //           Text('/斤')
                    //             .fontSize(8)
                    //             .fontColor('#ff7e7e7e')
                    //             .margin({bottom:10})
                    //         }
                    //         .justifyContent(FlexAlign.End)
                    //         .width('18%')
                    //         .height('100%')
                    //       }
                    //       //.backgroundColor('#394829')
                    //       .width('40%')
                    //       .height('100%')
                    //
                    //     }
                    //     //.backgroundColor('#984324')
                    //     .width('100%')
                    //     .height('55%')
                    //   }.width('100%').height('32%').justifyContent(FlexAlign.Start)
                    //   .backgroundColor('#FFFFFF')
                    //   .borderRadius(10)
                    // }.width(180).height(200).margin(10)
                    // .shadow({ radius: 15, color: Color.Gray })
                    // .borderRadius(10)
                    // .backgroundColor('#FFFFFF')
                    // .onClick(()=>{
                    //   //console.log('11111')
                    //   router.pushUrl({url:item.url})
                    // })
                    Column(){
                      //图片
                      Column(){
                        Image(item.image).width('98%').height('98%')
                          .borderRadius(10)
                          .interpolation(ImageInterpolation.High)
                          .margin({left:5,right:5,top:2})
                      }
                      .width('100%').height('70%')
                      //.backgroundColor('#873424')
                      .borderRadius(10)
                      //品类名称
                      Column(){
                        Text(item.name)
                          .fontSize(20)
                      }
                      .width('100%').height('30%')
                      //.backgroundColor('#382193')
                      .borderRadius(10)
                      .alignItems(HorizontalAlign.Center)
                      .justifyContent(FlexAlign.Center)

                    }
                    .width(130).height(120)
                    //.backgroundColor('#328133')
                    .borderRadius(10)
                    .onClick(()=>{
                      //console.log('11111')
                     //router.pushUrl({url:item.url})
                    })
                  }
                  .borderRadius(10)
                  .margin(5)
                }
              )
            }

          }
          .lanes(3)
          .width('100%')
          .scrollBar(BarState.Off)
          List(){
            ListItemGroup(){
              ListItem(){
                Column(){
                  Text('全部品类')
                    .fontSize(25)
                    .fontWeight(FontWeight.Bold)

                }
                .width('100%')
                .height(40)
                .alignItems(HorizontalAlign.Start)
                .justifyContent(FlexAlign.Center)
                .margin({left:5})
                //.backgroundColor('#923813')
              }
            }
            ForEach(
              this.goodsItemList2,
              (item:ClassificationGoods)=>{
                ListItem(){
                  Row(){
                    Row(){
                      Text(JSON.stringify(item.index))
                        .fontSize(20)
                        .fontWeight(FontWeight.Medium)
                        .fontColor('#ff404040')
                      }
                      .margin({left:10})
                      .width('10%')
                      .height('100%')
                    Row(){
                      Text(item.name)
                        .fontSize(20)
                        .fontWeight(FontWeight.Medium)
                        .fontColor('#ff404040')
                    }.width('90%').height('100%')
                    .margin({left:5})
                    }
                  }.width('95%').height(50).margin(2)
                  //.shadow({ radius: 15, color: Color.Gray })
                  .borderRadius(10)
                .backgroundColor('#fff8f8f8')
                  .onClick(()=>{
                    //console.log('11111')
                    //router.pushUrl({url:item.url})
                  })
                }
            )
          }
          .lanes(1)
          .width('100%')
          .scrollBar(BarState.Off)
        }
      }
    }
    .width('100%')
    .height('100%')

  }
}