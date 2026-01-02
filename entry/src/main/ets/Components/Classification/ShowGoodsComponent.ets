import { TabbarItem2, tabbarItemList2 } from "../../models/TabbarItem2"
import { promptAction } from "@kit.ArkUI";
import { GoodsListComponent } from "./GoodsListComponent";
import { ClassificationGoods, commodity1, commodity2 } from "../../models/ClassificationGoods";

@Component
export  struct ShowGoodsComponent {
  @State selectIndex1:number = 3;
  @State tabbarItemList: TabbarItem2[] = tabbarItemList2
  @State goodsItemList1: ClassificationGoods[] = commodity1
  @State goodsItemList2: ClassificationGoods[] = commodity2

  controller:TabsController = new TabsController()
  build() {
    Row(){
      Tabs({ barPosition: BarPosition.Start,index:this.selectIndex1,controller:this.controller }) {
        TabContent(){
          GoodsListComponent({goodsItemList1:$goodsItemList1,goodsItemList2:$goodsItemList2})
        }.tabBar(this.tabbarBuilder(tabbarItemList2[0],0))
        TabContent(){
          GoodsListComponent({goodsItemList1:$goodsItemList1,goodsItemList2:$goodsItemList2})
        }.tabBar(this.tabbarBuilder(tabbarItemList2[1],1))
        TabContent(){
          GoodsListComponent({goodsItemList1:$goodsItemList1,goodsItemList2:$goodsItemList2})
        }.tabBar(this.tabbarBuilder(tabbarItemList2[2],2))
        TabContent(){
          GoodsListComponent({goodsItemList1:$goodsItemList1,goodsItemList2:$goodsItemList2})
        }.tabBar(this.tabbarBuilder(tabbarItemList2[3],3))
        TabContent(){
          GoodsListComponent({goodsItemList1:$goodsItemList1,goodsItemList2:$goodsItemList2})
        }.tabBar(this.tabbarBuilder(tabbarItemList2[4],4))
        TabContent(){
          GoodsListComponent({goodsItemList1:$goodsItemList1,goodsItemList2:$goodsItemList2})
        }.tabBar(this.tabbarBuilder(tabbarItemList2[5],5))
        TabContent(){
          GoodsListComponent({goodsItemList1:$goodsItemList1,goodsItemList2:$goodsItemList2})
        }.tabBar(this.tabbarBuilder(tabbarItemList2[6],6))
        TabContent(){
          GoodsListComponent({goodsItemList1:$goodsItemList1,goodsItemList2:$goodsItemList2})
        }.tabBar(this.tabbarBuilder(tabbarItemList2[7],7))
        TabContent(){
          GoodsListComponent({goodsItemList1:$goodsItemList1,goodsItemList2:$goodsItemList2})
        }.tabBar(this.tabbarBuilder(tabbarItemList2[8],8))
        TabContent(){
          GoodsListComponent({goodsItemList1:$goodsItemList1,goodsItemList2:$goodsItemList2})
        }.tabBar(this.tabbarBuilder(tabbarItemList2[9],9))
        TabContent(){
          GoodsListComponent({goodsItemList1:$goodsItemList1,goodsItemList2:$goodsItemList2})
        }.tabBar(this.tabbarBuilder(tabbarItemList2[10],10))
      }
      .barWidth(100)
      .backgroundColor('#ffffffff')
      .vertical(true)
      .width('100%')
      .height('100%')
      .scrollable(false)
      //.barMode(BarMode.Scrollable)
      .onChange((index1:number)=>{
        this.selectIndex1 = index1
        promptAction.showToast({message:'当前页面为：' + this.selectIndex1})
      })
    }.height('88%').width('100%').backgroundColor('#581733')
  }

  @Builder
  tabbarBuilder(item:TabbarItem2,index1:number){
    Column(){
      if(this.selectIndex1 == index1){
        Column(){
          Text(item.title).width('100%').height(14).fontSize(20).fontWeight(FontWeight.Bold)
            .fontColor('#ffef8813')
            .textAlign(TextAlign.Center)
            .margin({bottom:7})
        }.width('100%').height('100%').backgroundColor('#ffffffff')
        .alignItems(HorizontalAlign.Center)
        .justifyContent(FlexAlign.Center)
      }
      else {
        Column(){
          Text(item.title).width('100%').height(14).fontSize(15).fontWeight(FontWeight.Regular)
            .textAlign(TextAlign.Center)
            .margin({bottom:7})
        }.width('100%').height('100%').backgroundColor('#fff6f6f6')
        .alignItems(HorizontalAlign.Center)
        .justifyContent(FlexAlign.Center)
      }
    }
    .height(57)
    .width(120)
    .margin({left:-6})
    .alignItems(HorizontalAlign.Center)
    .justifyContent(FlexAlign.Center)
  }
}
