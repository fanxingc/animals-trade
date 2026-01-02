import { formToJSON } from "@ohos/axios"
import { it } from "@ohos/hypium"
import { marketData, MarketDataList } from "../../models/MarketData"

class DividerTmp {
  strokeWidth: Length = 1
  startMargin: Length = 60
  endMargin: Length = 10
  color: ResourceColor = '#ffe9f0f0'

  constructor(strokeWidth: Length, startMargin: Length, endMargin: Length, color: ResourceColor) {
    this.strokeWidth = strokeWidth
    this.startMargin = startMargin
    this.endMargin = endMargin
    this.color = color
  }
}


@Component
export struct FirstComponent {
  @State MarketItem : marketData[] = MarketDataList
  @State egDivider: DividerTmp = new DividerTmp(1, 5, 30, '#ffe9f0f0')
  build() {
    Column(){
      //更新时间
      Row(){
        Text('江苏省南京市江宁区 2024-12-14 更新')
          .fontColor("#ffffffff")
          .fontSize(15)
          .fontWeight(FontWeight.Regular)
          .margin({left : 25})
      }
      .width('100%').height('3%').alignItems(VerticalAlign.Top)
      //更新内容
      Row() {
        List() {
          ForEach(
            this.MarketItem,
            (item:marketData) => {
              ListItem(){
                Column(){

                  //种类
                  Row(){
                    Text(item.type)
                      .fontSize(25)
                      .fontWeight(FontWeight.Bold)
                  }.width('100%').height('30%')//.backgroundColor('#837213')
                  .alignItems(VerticalAlign.Bottom)
                  .justifyContent(FlexAlign.Center)
                  .borderRadius({topLeft:10,topRight:10})

                  //价格
                  Row(){
                    // if (item.image == $r('app.media.Up')) {
                    //   Text(JSON.stringify(item.price))
                    //     .fontSize(40)
                    //     .fontColor('#ffae0000')
                    //     .fontWeight(FontWeight.Bold)
                    // }else {
                    //   Text(JSON.stringify(item.price))
                    //     .fontSize(40)
                    //     .fontColor('#ff11ae00')
                    //     .fontWeight(FontWeight.Bold)
                    // }
                    Text(JSON.stringify(item.price))
                      .fontSize(45)
                      .fontColor(item.color)
                      .fontWeight(FontWeight.Bolder)

                  }.width('100%').height('40%')//.backgroundColor('#643564')
                  .alignItems(VerticalAlign.Center)
                  .justifyContent(FlexAlign.Center)

                  //涨跌
                  Row(){
                    Column(){
                      Text('较昨日')
                        .fontSize(18)
                        .fontColor("#ff6e6e6e")
                    }.height('100%').width('45%')
                    .alignItems(HorizontalAlign.End).justifyContent(FlexAlign.Center)
                    //涨跌数据
                    Column(){
                      // if (item.image == $r('app.media.Up')) {
                      //   Text(JSON.stringify(item.UpDown))
                      //     .fontSize(20)
                      //     .fontColor('#ffae0000')
                      // }else {
                      //   Text(JSON.stringify(item.UpDown))
                      //     .fontSize(20)
                      //     .fontColor('#ff11ae00')
                      // }
                      Text(JSON.stringify(item.UpDown))
                        .fontSize(20)
                        .fontColor(item.color)
                        .fontWeight(FontWeight.Medium)
                    }.height('100%').width('30%')
                    .alignItems(HorizontalAlign.End).justifyContent(FlexAlign.Center)
                    //图片
                    Column(){
                      Image(item.image)
                        .width(22)
                        .height(22)
                    }.height('100%').width('25%')
                    .alignItems(HorizontalAlign.Start).justifyContent(FlexAlign.Center)
                  }.width('100%').height('30%')//.backgroundColor('#ff135683')
                  .borderRadius({bottomLeft:10,bottomRight:10})
                }
                .width('90%')
                .height('80%')
                .backgroundColor('#ffffffff')
                .borderRadius(10)
                .shadow({ radius: 15, color: Color.White })
              }
              .width('100%').height('100%')
            }
          )
        }
        .lanes(3)
        .margin({left:10})

      }.width('100%').height('60%')








      //今日热帖
      Row(){
        Column(){
          Text('今日').fontSize(30).fontWeight(FontWeight.Bolder)
          Text('热帖').fontSize(30).fontWeight(FontWeight.Bolder).fontColor('#ffef8813')
        }.width('18%').height('100%').alignItems(HorizontalAlign.Center).margin({left:16}).justifyContent(FlexAlign.Center)
        Column(){
          List(){

            ListItem(){
              Row(){
                Text('1.').margin({left:15}).fontColor('#ffef8813').fontWeight(FontWeight.Bold)
                Text('肉羊如何一个月平稳长14斤以上？').margin({left:15}).fontColor("#ff6e6e6e")
              }.width('100%').height('33%').backgroundColor('#ffffff').borderRadius({topLeft:10,topRight:10})
            }

            ListItem(){
              Row(){
                Text('2.').margin({left:15}).fontColor('#ffef8813').fontWeight(FontWeight.Bold)
                Text('水牛价格什么时候才能迎来回暖').margin({left:15}).fontColor("#ff6e6e6e")
              }.width('100%').height('33%').backgroundColor('#ffffff')
            }

            ListItem(){
              Row(){
                Text('3.').margin({left:15}).fontColor('#ffef8813').fontWeight(FontWeight.Bold)
                Text('2025年肉鸽市场将进一步扩张').margin({left:15}).fontColor("#ff6e6e6e")
              }.width('100%').height('33%').backgroundColor('#ffffffff').borderRadius({bottomLeft:10,bottomRight:10})
            }

          } .divider(this.egDivider).width('93%').height('100%')
          .shadow({ radius: 0.5, color: Color.Orange })
          .borderRadius(10)
        }.width('82%').height('98%').alignItems(HorizontalAlign.Start).justifyContent(FlexAlign.Center)
        .borderRadius({topLeft:10,topRight:10})
      }.width('100%').height('37%')











    }
   .width('100%').height(350)//.backgroundColor('#882733')
    .linearGradient({
      angle: 180,
      colors: [[0xffef8813, 0.0],[0xFFFFFF, 1.0]]
    })
  }
}