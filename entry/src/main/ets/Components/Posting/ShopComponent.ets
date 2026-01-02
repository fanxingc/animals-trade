import { Mycommodity, MyCommodity } from "../../models/Mycommodity"

@Component
export struct ShopComponent {
  @State swiperList: string[] = ['请输入您想要搜索的商品名称','羊','猪']
  @State mycommodity: MyCommodity[] = Mycommodity

  build() {
    Column(){

      //搜索栏
      Row(){
        Stack(){
          TextInput()
            .width('92%')
            .backgroundColor('#FFFFFF')
            .height(45)
            .margin({right:18})

          Row(){
            Image($r('app.media.search'))
              .width(20)
              .height(20)
              .margin({left:20})
            Swiper(){
              ForEach(
                this.swiperList,
                (item:string) =>{
                  Row(){
                    Text(item)
                      .fontColor('#ffcfcfcf')
                  }
                  //.backgroundColor('#837482')
                  .width('90%')

                  // TextInput({text:item})
                  //   .width('95%')
                  //   .backgroundColor('#FFFFFF')
                  //   .height(40)
                }
              )
            }.autoPlay(true)
            .loop(true)
            .vertical(true)
            .indicator(false)
            .interval(5000)

            //.width('60%')
          }
          //.width('80%')
          //.backgroundColor('#827313')


          Button('搜 索')
            .fontColor('#ffef8813')//#363636
            .width(87)
            .margin({ top:3,bottom:3,left:310 })
            .backgroundColor('#ff4e4e4e')
            .height(36)
        }

      }
      .width('100%')
      .alignItems(VerticalAlign.Center)
      .justifyContent(FlexAlign.Center)
      .height('15%')
      .backgroundColor('#ffef8813')

      //商品列表
      Column(){
        List({space:10}){
          ForEach(
            this.mycommodity,
            (item:MyCommodity)=>{
              ListItem(){
                Column({space:10}){
                  Row(){
                    //商品图片
                    Row(){
                      Image(item.image)
                        .width(145)
                        .height(150)
                        .borderRadius(10)
                    }
                    .width('30%')
                    .height('100%')
                    .alignItems(VerticalAlign.Center)
                    .justifyContent(FlexAlign.Center)
                    .borderRadius({topLeft:10,bottomLeft:10})

                    //商品信息
                    Row(){

                      //商品详细信息
                      Column(){
                        Row(){
                          Text(item.name)
                            .margin({left:10})
                            .fontSize(30)
                            .fontWeight(FontWeight.Bold)
                        }
                        .width('100%')
                        .height('30%')
                        //.backgroundColor('#938133')

                        Column({space:8}){
                          Text("数量：" + item.count)
                            .margin({left:10})
                            .fontColor('#ff3b3b3b')
                          Text("重量：" + item.weight)
                            .margin({left:10})
                            .fontColor('#ff3b3b3b')
                          Text("电话：" + JSON.stringify(item.phone))
                            .margin({left:10})
                            .fontColor('#ff3b3b3b')
                        }
                        .alignItems(HorizontalAlign.Start)
                        .justifyContent(FlexAlign.Center)
                        .width('100%')
                        .height('70%')

                        Column(){

                        }
                        .width('100%')
                        .height('10%')

                      }
                      .alignItems(HorizontalAlign.Start)
                      .justifyContent(FlexAlign.Center)
                      .width('60%')
                      .height('100%')
                      //.backgroundColor('#874384')

                      //商品价格以及编辑
                      Column(){

                        Row(){
                          Text( ' ￥' + JSON.stringify(item.price))
                            .fontColor('#ffff0000')
                            .fontWeight(FontWeight.Bolder)
                            .fontSize(40)
                          Text('元/斤')
                            .fontColor('#ff585858')
                            .fontWeight(FontWeight.Medium)
                            .fontSize(12)
                        }.width('100%').height('60%')
                        .alignItems(VerticalAlign.Bottom)
                        .borderRadius({topRight:10})

                        Row(){
                          Button('编 辑',{ type: ButtonType.Capsule, stateEffect: true })
                            .width(110)
                            .height(40)
                            .fontColor('#ffffff')
                            .backgroundColor('#ffef8813')
                        }.width('100%').height('40%')
                        .alignItems(VerticalAlign.Center)
                        .justifyContent(FlexAlign.Center)
                        .borderRadius({bottomRight:10})

                      }
                      .width('40%')
                      .height('100%')
                      //.alignItems(VerticalAlign.Center)
                      //.backgroundColor('#ffbc1fb5')
                      .borderRadius({bottomRight:10,topRight:10})

                    }
                    .width('70%')
                    .height('100%')
                    //.backgroundColor('#ffd09849')
                    .borderRadius({bottomRight:10,topRight:10})

                  }
                  .alignItems(VerticalAlign.Center)
                  .justifyContent(FlexAlign.Center)
                  .borderRadius(10)
                  .width('95%')
                  .height('90%')
                  //.backgroundColor('#837424')
                }
                .alignItems(HorizontalAlign.Center)
                .justifyContent(FlexAlign.Center)
                .width('95%')
                .height(180)
                .shadow({ radius: 15, color: Color.White})
                .backgroundColor('#ffffff')
                .borderRadius(10)
              }
              .width('100%')
              .height(180)
              .margin({top:10})
              //.backgroundColor('#ffb84545')

          })
        }.lanes(1).width('100%').height('100%')
      }.width('100%').height('85%')
      .backgroundColor('#ffececec')
      .alignItems(HorizontalAlign.Center)
      .justifyContent(FlexAlign.Start)
    }
  }
}