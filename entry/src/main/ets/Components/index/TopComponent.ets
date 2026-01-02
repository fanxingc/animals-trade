@Component
export  struct TopComponent{
  @State swiperList: string[] = ['请输入您想要搜索的商品名称','羊','猪']
  build() {
    Row(){
      //第一部分
      Column(){
        Image($r('app.media.Location')).width(35).height(35).aspectRatio(1).margin({top:18,left:25})
        Text('江宁区').fontColor('#ffffff').fontSize(13).fontWeight(FontWeight.Medium).margin({top:6,left:25})
      }.width('12%').height('100%')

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

      }.margin({left:5})
      .width('88%')
      .alignItems(VerticalAlign.Center)
      .justifyContent(FlexAlign.Center)
    }.width('100%').height(95)
    .backgroundColor('#ffef8813')
    // .linearGradient({
    //   angle: 180,
    //   colors: [[0xffb9f148, 0.0],[0xffb9f148, 0.3],[0xFFFFFF, 1.0]]
    // })
  }
}