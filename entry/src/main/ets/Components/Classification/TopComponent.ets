@Component
export  struct TopComponent{
  @State swiperList: string[] = ['请输入您想要搜索的商品名称','羊','猪']
  build() {
    Column(){
      Row(){
        Stack(){
          TextInput()
            .width('92%')
            .backgroundColor('#FFFFFF')
            .height(40)
            .margin({right:12})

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
            .width(60)
            .margin({ top:3,bottom:3,left:355})
            .backgroundColor('#ff4e4e4e')
            .height(30)
        }

      }.margin({top:10,left:15})
      .width('100%')
      .alignItems(VerticalAlign.Center)
    }.width('100%').height(80)
    .alignItems(HorizontalAlign.Start).justifyContent(FlexAlign.Start)
    .linearGradient({
      angle: 180,
      colors: [[0xffef8813, 0.0],[0xffef8813, 0.3],[0xFFFFFF, 1.0]]
    })
  }
}