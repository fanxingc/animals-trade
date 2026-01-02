import { Mycommodity, MyCommodity } from "../../models/Mycommodity"

@Component
export struct WriteComponent {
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
                  .width('90%')
                }
              )
            }.autoPlay(true)
            .loop(true)
            .vertical(true)
            .indicator(false)
            .interval(5000)
          }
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

      //帖子列表
      Column(){
        List({space:10}){
          ForEach(
            this.mycommodity,
            (item:MyCommodity)=>{
              ListItem(){
                Column({space:10}){
                 //用户信息
                  Row(){
                    //Image()
                 }
                 .width('100%').height('20%')

                 //帖子正文
                 Column(){

                 }
                 .width('100%').height('70%')
                 //浏览量/点赞量
                  Row(){

                  }
                  .width('100%').height('10%')
                }
                .alignItems(HorizontalAlign.Center)
                .justifyContent(FlexAlign.Center)
                .width('95%')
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