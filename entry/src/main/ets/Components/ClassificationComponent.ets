import { ShowGoodsComponent } from "./Classification/ShowGoodsComponent"
import { TopComponent } from "./Classification/TopComponent"

@Component
export struct ClassificationComponent{

  build() {
    List(){
      ListItem(){
        Column(){
          //第一部分
          TopComponent()
          //第二部分：商品展示
          ShowGoodsComponent()
        }
      }
    }
    .width('100%').height('100%')
  }
}