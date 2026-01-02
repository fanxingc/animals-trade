import { test } from "../api/api"
import { getHomeDataApi } from "../api/home"
import { commodity, commodity2, Goods } from "../models/Goods"
import { FirstComponent } from "./index/FirstComponent"
import { SecondComponent } from "./index/SecondComponent"
import { ThirdComponent } from "./index/ThirdComponent"
import { TopComponent } from "./index/TopComponent"
import { JSON } from "@kit.ArkTS"

@Component
export struct IndexComponent {
  @State goodsItemList1: Goods[] = []
  @State goodsItemList2: Goods[] = []
  //获取首页数据的函数
  getGoodsData = async () => {
    const result = await getHomeDataApi()
    return result
    console.log(JSON.stringify(result))
  }

  //生命周期：页面初始化渲染时触发
  aboutToAppear(): void {
    test()
      .then((res) => {
        let data: tool = (res.data as tool);
        // this.goodsItemList1 = data.records

        Object.entries(data.records as Item[]).forEach((value) => {
          console.log("zzx item: " + JSON.stringify(value[1]))
          let data:Goods = {
            id: (value[1]).goods.id,
            name: (value[1]).goods.kind,
            image: (value[1]).goods.picture,
            price:(value[1]).goods.price,
            //数量
            count : (value[1]).goods.total,
            //卖家
            owner:(value[1]).goods.account,
            //用户头像
            avatar:(value[1]).user.avatar,
            //重量
            weight:(value[1]).goods.weight,
            //浏览量
            views:(value[1]).goods.viewCount,
          }
          this.goodsItemList1.push(data)

        });

        console.log("1111111111111111: " + JSON.stringify(this.goodsItemList1))

      })
  }

  build() {

    Column(){
      TopComponent()
      List() {
        ListItem() {
          Column(){
            Column() {
              //第一部分

            }
            Column(){
              //第二部分
              //FirstComponent()
              //第三部分
              ThirdComponent({ goodsItemList: this.goodsItemList1 })
            }
          }

        }
      }.width('100%').height('100%')
    }

  }

  // build() {
  //
  //   Column(){
  //     //第一部分
  //     TopComponent()
  //     List(){
  //       ListItem(){
  //         Column(){
  //           //第二部分
  //           FirstComponent()
  //           //第三部分
  //           ThirdComponent({goodsItemList:$goodsItemList1})
  //         }
  //
  //       }
  //     }
  //
  //   }.width('100%').height('100%')
  // }
}

interface tool {
  records: object
}

interface Item {
  goods: res_Goods
  user: res_User

}

interface res_Goods {
  id: number
  kind:string
  picture:string
  price:number
  total:string
  account:string
  weight:string
  viewCount:number
}

interface res_User {
  id: number
  avatar:string
}
