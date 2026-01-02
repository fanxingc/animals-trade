export class MyCommodity{
  id?: number
  name: string = ''
  image: ResourceStr = ''
  price?: number
  //数量
  count : string = ''
  //跳转
  url?: string
  //重量
  weight : string = ''
  //浏览量
  views? : number
  //联系电话
  phone? : number
}

export const Mycommodity: MyCommodity[] = [
  {
    name: '黑山羊',
    price: 18,
    image: $r('app.media.shanyang'),
    count: '50',
    weight:'90',
    phone :18052906008
  },
  {
    name: '白山羊',
    price: 20,
    image: $r('app.media.shanyang2'),
    count: '300',
    weight:'100',
    phone :18052906008
  },
  {
    name: '白山羊',
    price: 20,
    image: $r('app.media.shanyang2'),
    count: '300',
    weight:'100',
    phone :18052906008
  },
  {
    name: '白山羊',
    price: 20,
    image: $r('app.media.shanyang2'),
    count: '300',
    weight:'100',
    phone :18052906008
  },

]