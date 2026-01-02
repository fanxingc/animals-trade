//import { label } from '../components/label'
import App from '@system.app'
import { ComposeListItem } from '@ohos.arkui.advanced.ComposeListItem'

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

@Entry
@Component
export struct my {
  @State index: number = 0
  @State MyData: Mydate[] = []
  @State Myinfo: Mydate = new Mydate()
  @State egDivider: DividerTmp = new DividerTmp(1, 5, 30, '#ffe9f0f0')

  aboutToAppear(): void {
    this.MyData.push(new Mydate("江苏", "24", "aaa", "大道不该如此小。",
      ["测试", "吊毛", "讨厌二次元", "不写ArkTs感觉浑身有你吗的一群蚂蚁在爬"]))

    this.Myinfo.setData(
      this.MyData[this.index].IPAddress,
      this.MyData[this.index].age,
      this.MyData[this.index].Username,
      this.MyData[this.index].signature,
      this.MyData[this.index].labels
    );
  }

  build() {
    RelativeContainer() {
      Column() {
        Stack({ alignContent: Alignment.Top }) {
          //背景
          Column() {
            Image($r("app.media.User2"))
              .objectFit(ImageFit.Cover)
              .width("100%")
              .height("50%")
          }


          Scroll() {
            Stack({ alignContent: Alignment.Top }) {

              Column() {

                // 年龄 ip 编辑资料
                Row() {
                  Row({ space: 8 }) {
                    Text(this.Myinfo.age).fontSize(15)
                    Text(this.Myinfo.IPAddress).fontSize(15)
                  }
                  .width("50%")
                  .height(30)
                  .alignItems(VerticalAlign.Center)
                  .margin({ left: "140vp" })


                  Button('编辑资料')
                    .fontColor('#ffef8813')//#363636
                    .width(100)
                    //.margin({ top:3,bottom:3,left:310 })
                    .backgroundColor('#ff4e4e4e')
                    .height(36)
                  .margin({ right: "10vp" })
                }
                .width("95%")
                .margin({ top: "35vp" })
                .height(25)
                .justifyContent(FlexAlign.SpaceBetween)


                // 收藏栏
                Row() {
                  //1
                  Column({space:8}){
                    Image($r('app.media.liulan'))
                      .width(50)
                      .height(50)
                    Text('我的浏览')
                      .fontSize(14)
                      .fontWeight(FontWeight.Medium)
                      .fontColor('#ff3e3e3e')
                  }
                  .height('100%')
                  .width('25%')
                  //.backgroundColor('#ff73ba25')
                  .alignItems(HorizontalAlign.Center)
                  .justifyContent(FlexAlign.Center)
                  .borderRadius({topLeft:20,bottomLeft:20})
                  //2
                  Column({space:8}){
                    Image($r("app.media.guanzhu"))
                      .width(50)
                      .height(50)
                    Text('我的关注')
                      .fontSize(14)
                      .fontWeight(FontWeight.Medium)
                      .fontColor('#ff3e3e3e')
                  }
                  .height('100%')
                  .width('25%')
                  .alignItems(HorizontalAlign.Center)
                  .justifyContent(FlexAlign.Center)
                  //.backgroundColor('#ff47867d')

                  //3
                  Column({space:8}){
                    Image($r('app.media.shoucang'))
                      .width(50)
                      .height(50)
                    Text('我的收藏')
                      .fontSize(14)
                      .fontWeight(FontWeight.Medium)
                      .fontColor('#ff3e3e3e')
                  }
                  .height('100%')
                  .width('25%')
                  .alignItems(HorizontalAlign.Center)
                  .justifyContent(FlexAlign.Center)
                  //.backgroundColor('#ff861699')
                  //4
                  Column({space:8}){
                    Image($r('app.media.setting'))
                      .width(50)
                      .height(50)
                    Text('设 置')
                      .fontSize(14)
                      .fontWeight(FontWeight.Medium)
                      .fontColor('#ff3e3e3e')
                  }
                  .height('100%')
                  .width('25%')
                  .alignItems(HorizontalAlign.Center)
                  .justifyContent(FlexAlign.Center)
                  .borderRadius({topRight:20,bottomRight:20})
                  //.backgroundColor('#fff5ad1d')


                }
                .height(100)
                .width("95%")
                .shadow({ radius: 10, color: Color.White})
                .borderRadius(20)
                .margin({top:"5vp"})
                .backgroundColor('#ffffffff')

                //订单管理
                Column(){
                 Column(){

                   Row(){
                     Text('订单管理')
                       .fontSize(25)
                       .fontWeight(FontWeight.Bold)
                   }
                   .margin({top:15,right:330})

                   Row(){
                     Column(){
                       Image($r('app.media.fabu'))
                         .width(45)
                         .height(45)
                       Text('已发布')
                         .margin({top:10})
                         .fontSize(14)
                         .fontWeight(FontWeight.Medium)
                         .fontColor('#ff3e3e3e')
                     }
                     .margin({top:25})
                     .width('20%')
                     .height('100%')
                     Column(){
                       Image($r('app.media.sell'))
                         .width(45)
                         .height(45)
                       Text('已售出')
                         .margin({top:10})
                         .fontSize(14)
                         .fontWeight(FontWeight.Medium)
                         .fontColor('#ff3e3e3e')
                     }
                     .margin({top:25})
                     .width('20%')
                     .height('100%')
                     Column(){
                       Image($r('app.media.Buy'))
                         .width(45)
                         .height(45)
                       Text('购买记录')
                         .margin({top:10})
                         .fontSize(14)
                         .fontWeight(FontWeight.Medium)
                         .fontColor('#ff3e3e3e')
                     }
                     .margin({top:25})
                     .width('20%')
                     .height('100%')
                     Column(){
                       Image($r('app.media.qiugou'))
                         .width(45)
                         .height(45)
                       Text('求购')
                         .margin({top:10})
                         .fontSize(14)
                         .fontWeight(FontWeight.Medium)
                         .fontColor('#ff3e3e3e')
                     }
                     .margin({top:25})
                     .width('20%')
                     .height('100%')
                     Column(){
                       Image($r('app.media.message'))
                         .width(45)
                         .height(45)
                       Text('我的消息')
                         .margin({top:10})
                         .fontSize(14)
                         .fontWeight(FontWeight.Medium)
                         .fontColor('#ff3e3e3e')
                     }
                     .margin({top:25})
                     .width('20%')
                     .height('100%')
                   }

                 }
                 .margin({top:30})
                 .width('95%')
                  .height(160)
                  .margin({top:20})
                 .borderRadius(20)
                  .backgroundColor("#ffffffff")
                }
                .margin({top:"5vp"})
                .alignItems(HorizontalAlign.Center)

                //论坛管理
                Column(){
                  Row(){
                    Text('论坛管理')
                      .fontSize(25)
                      .fontWeight(FontWeight.Bold)
                  }
                  .margin({top:15,right:330})

                  Row(){
                    Column(){
                      Image($r('app.media.mytalk'))
                        .width(45)
                        .height(45)
                      Text('我的帖子')
                        .margin({top:7})
                        .fontSize(14)
                        .fontWeight(FontWeight.Medium)
                        .fontColor('#ff3e3e3e')
                    }
                    .margin({top:25})
                    .width('25%')
                    .height('100%')

                    Column(){
                      Image($r('app.media.shoucang2'))
                        .width(45)
                        .height(45)
                      Text('收藏')
                        .margin({top:7})
                        .fontSize(14)
                        .fontWeight(FontWeight.Medium)
                        .fontColor('#ff3e3e3e')
                    }
                    .margin({top:25})
                    .width('25%')
                    .height('100%')

                    Column(){
                      Image($r('app.media.write'))
                        .width(45)
                        .height(45)
                      Text('发布')
                        .margin({top:7})
                        .fontSize(14)
                        .fontWeight(FontWeight.Medium)
                        .fontColor('#ff3e3e3e')
                    }
                    .margin({top:25})
                    .width('25%')
                    .height('100%')

                    Column(){
                      Image($r('app.media.history'))
                        .width(45)
                        .height(45)
                      Text('浏览历史')
                        .margin({top:7})
                        .fontSize(14)
                        .fontWeight(FontWeight.Medium)
                        .fontColor('#ff3e3e3e')
                    }
                    .margin({top:25})
                    .width('25%')
                    .height('100%')
                  }

                }
                .margin({top:30})
                .width('95%')
                .height(160)
                .margin({top:20})
                .borderRadius(20)
                .backgroundColor("#ffffffff")

                //反馈渠道
                Column(){
                  List(){
                    ListItem(){
                     Row(){
                        Image($r('app.media.advise'))
                          .width(35)
                          .height(35)
                          .margin({left:20})
                        Text('意见反馈').margin({left:15}).fontColor("#ff6e6e6e")
                      }.width('100%').height('33%').backgroundColor('#ffffff').borderRadius({topLeft:10,topRight:10})
                    }

                    ListItem(){
                      Row(){
                        Image($r('app.media.kefu'))
                          .width(35)
                          .height(35)
                          .margin({left:20})
                        Text('联系客服').margin({left:15}).fontColor("#ff6e6e6e")
                      }.width('100%').height('33%').backgroundColor('#ffffff').borderRadius({bottomLeft:10,bottomRight:10})
                    }

                  } .divider(this.egDivider).width('100%').height('100%')
                  .margin({top:10})
                  //.shadow({ radius: 0.5, color: Color.Orange })
                  .borderRadius(10)
                }.width('95%').height(200).alignItems(HorizontalAlign.Start).justifyContent(FlexAlign.Center)
              }
              .border({ radius: { topLeft: 40, topRight: 40 } })
              // .height(170)
              .width("100%")
              .backgroundColor(Color.White)
              .margin({ top: "160vp" })
              .backgroundColor('#fff6f6f6')





              // 头像用户名
              Row({space:10}) {

                Image($r('app.media.User1'))
                  .height(120)
                  .borderRadius(50)
                Text("用户名")
                  .margin({ top: "30vp" })
                  .fontColor("Black")
                  .fontSize(25)
                  .fontWeight(FontWeight.Medium)

              }
              .margin({ top: 110 , right: 300 })
              // .height("32%")
            }

          }


        }

      }

    }

  }
}

@Observed
export class Mydate {
  IPAddress: string = ""
  age: string = ""
  Username: string = ""
  signature: string = ""
  labels: string[] = []

  constructor(IPAddress?: string, age?: string, Username?: string, signature?: string, labels?: string[]) {
    if (IPAddress) {
      this.IPAddress = IPAddress;
    }
    if (age) {
      this.age = age;
    }
    if (Username) {
      this.Username = Username;
    }
    if (signature) {
      this.signature = signature
    }
    if (labels) {
      this.labels = labels
    }
  }


  setData(IPAddress: string, age: string, Username: string, signature: string, labels: string[]) {
    this.IPAddress = IPAddress;
    this.age = age;
    this.Username = Username;
    this.signature = signature
    this.labels = labels
  }
}

interface GroupData {
  GroupName: string
  GroupIntroduction: string

}




















