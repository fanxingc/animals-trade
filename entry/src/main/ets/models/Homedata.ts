export  interface HomeData {
  "Carousel" : TopCarouselList
  "Goods" : GoodsList
}

export interface CarouselItem {
  "id" : number,
  "name" : string
  "imageUrl" : string
}

export type TopCarouselList = CarouselItem[]

export interface GoodItem {
  "id" : number
  "name" : string
  "image" : string
  "price" : number
  //数量
  "count" : string
  //卖家
  "owner" : string
  //跳转
  "url" : string
  //用户头像
  "avatar" : string
  //重量
  "weight" : string
  //浏览量
  "views" : number
}


export type GoodsList = GoodItem[]