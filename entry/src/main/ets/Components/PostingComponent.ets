import { TopComponent } from "./Classification/TopComponent"
import { ShopComponent } from "./Posting/ShopComponent"
import { WriteComponent } from "./Posting/WriteComponent"

//import { TopComponent2 } from "./Posting/TopComponent2"

@Component
export struct PostingComponent {
  @State currentIndex: number = 0
  @Builder tabBuilder(title: string, targetIndex: number) {
    Column() {
      Text(title)
        .fontColor(this.currentIndex === targetIndex ? '#ffffffff' : '#ffef8813')
        .fontSize(25)
        .fontWeight(FontWeight.Medium)
        .margin({top : 10})
    }
    .width('100%').height('100%')
    .backgroundColor(this.currentIndex === targetIndex ? '#ffef8813' : '#ffffffff')
    .justifyContent(FlexAlign.Center)
    .borderRadius(this.currentIndex === targetIndex ? { topLeft:30,topRight: 30} : { topLeft:0 })
  }

  build() {
    Column(){
      Tabs({ barPosition: BarPosition.Start }){
        TabContent(){
          ShopComponent()
        }.tabBar(this.tabBuilder('发布商品', 0))
        TabContent(){
          WriteComponent()
          // Column(){
          //
          // }
          // .width('100%')
          // .height('100%')
          // .backgroundColor('#ff46539b')
        }.tabBar(this.tabBuilder('发布帖子', 1))
      }
      .barBackgroundColor('#ffffffff')
      .onChange((index: number) => {
        this.currentIndex = index
      })
    }.width('100%').height('100%')
    //.backgroundColor('#287314')
  }
}