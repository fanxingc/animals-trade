import { router } from '@kit.ArkUI';

@Entry
@Component
struct AppFiring {
  @State message: string = '欢迎页面';
  //组件的生命周期函数，组件渲染之前调用
  aboutToAppear(): void {
  setTimeout(()=>{
    router.replaceUrl({url:'pages/MainPage'})
  },1000)
  }

  build() {
    Column(){
      Image($r('app.media.AppFiring')).objectFit(ImageFit.Fill)
    }
    .width('100%')
    .height('100%')
  }
}