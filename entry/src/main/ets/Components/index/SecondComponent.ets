import { getCarouselDataApi } from "../../api/home"
import { PictureItem, pictureList } from "../../models/Carousel"
import { TopCarouselList } from "../../models/Homedata"

@Component
export struct SecondComponent{
  @State pictureitem: PictureItem[] = pictureList
  @State CarouselDataList :TopCarouselList = []

  getCarouselList = async () => {
    this.CarouselDataList = await getCarouselDataApi()
    //console.log(JSON.stringify(this.GoodsDataList))
  }

  aboutToAppear(): void {
    this.getCarouselList()
  }


  build() {
    Column(){
      Swiper(){
        ForEach(
          this.pictureitem,
          (item:PictureItem)=>{
            Column(){
              Image(item.itemPicture).width('100%').height('100%')
            }.width('100%').height('95%')
          }
        )
      }.width('95%').height('85%')
      .loop(true)
      .autoPlay(true)
      .interval(5000)
      .borderRadius('12vp')
      .margin({bottom:5})
      .shadow({ radius: 10, color: Color.Grey })
    }.width('100%').height(165)
    .alignItems(HorizontalAlign.Center)
    .justifyContent(FlexAlign.End)
    // .linearGradient({
    //   angle: 180,
    //   colors: [[0xbfde86, 0.0],[0xbfde86, 0.1],[0xFFFFFF, 1.0]]
    // })
  }
}