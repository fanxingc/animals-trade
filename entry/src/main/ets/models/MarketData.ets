export class marketData{
  price : number = 0
  type : string = ''
  UpDown : number = 0.00
  image : ResourceStr = ''
  color : ResourceColor = ''
}

export const MarketDataList : marketData[] = [
  {
    price : 19.00,
    type : '海门公山羊',
    UpDown : 0.5,
    image : $r('app.media.Up'),
    color : '#ffa20000'
  },
  {
    price : 25.25,
    type : '鲁西黄牛',
    UpDown : 0.2,
    image : $r('app.media.Down'),
    color : '#ff1a8d00'
  },
  {
    price : 16.50,
    type : '黑猪',
    UpDown : 0.2,
    image : $r('app.media.Up'),
    color : '#ffa20000'
  },
]