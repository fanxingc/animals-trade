import { TabbarItem, tabbarItemList } from '../models/TabbarItem';
import { IndexComponent } from '../Components/indexComponent';
import { ClassificationComponent } from '../Components/ClassificationComponent';
import { MypageComponent } from '../Components/MyPageComponent';
import { test } from '../api/api';
import { PostingComponent } from '../Components/PostingComponent';

@Entry
@Component
struct MainPage {
  @State message: string = '主页面';
  @State selectIndex:number = 0;
  controller:TabsController = new TabsController()

  @State tabbarItemList: TabbarItem[] = tabbarItemList

  // aboutToAppear(): void {
  //   test()
  //     .then((res)=>{
  //
  //     })
  //
  // }

  build() {
   Tabs({barPosition:BarPosition.End,index:this.selectIndex,controller:this.controller}){
     TabContent(){
       //Text('首页')
       IndexComponent()
     }.tabBar(this.tabbarBuilder(tabbarItemList[0],0))
     TabContent(){
       //Text('分类')
       ClassificationComponent()
     }.tabBar(this.tabbarBuilder(tabbarItemList[1],1))
     TabContent(){
       //Text('发布')
       PostingComponent()
     }
     .tabBar(this.tabbarBuilder2(tabbarItemList[2],2))
     TabContent(){
       Text('贴吧')
     }.tabBar(this.tabbarBuilder(tabbarItemList[3],3))
     TabContent(){
       //Text('我的')
       MypageComponent()
     }.tabBar(this.tabbarBuilder(tabbarItemList[4],4))
   }
   .barHeight(85)
   //.backgroundColor('#983914')
   .onChange((index:number)=>{
     this.selectIndex = index
     //promptAction.showToast({message:'当前页面为：' + index})
   })
  }

  @Builder
  tabbarBuilder(item:TabbarItem,index:number){
    Column(){
      Image(this.selectIndex == index?item.icon_selected:item.icon_normal).width(38).height(38)
        .offset({
          y:(this.selectIndex == index?-3:0)
        })
        .animation({
          duration: 400,
          curve: Curve.Ease,
          iterations: 1,
          playMode: PlayMode.Normal
        })
          Text(item.title).width('100%').height(14).fontSize(16).fontWeight(FontWeight.Regular)
        .textAlign(TextAlign.Center)
        .margin({bottom:7})
    }
  }

  @Builder
  tabbarBuilder2(item:TabbarItem,index:number){
    Column(){
      Image(this.selectIndex == index?item.icon_selected:item.icon_normal)
        .margin({bottom:5})
        .width(48).height(48)
      // Text(item.title).width('100%').height(14).fontSize(10).fontWeight(FontWeight.Regular)
      //   .textAlign(TextAlign.Center)
      //   .margin({bottom:7})
    }
    .borderRadius(30)
    .margin({bottom:10})
    .width(72)
    .height(40)
    //.backgroundColor('#ffb9f148')
  }



}