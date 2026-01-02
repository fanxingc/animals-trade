export class MyPosts{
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
  //用户头像
  avatar : ResourceStr = ''
}

export const MypostsList: MyPosts[] = [
  {
    name: '张子航',
    //price: 18,
    image: $r('app.media.shanyang'),
    count: '50',
    weight:'90',
    avatar:$r('app.media.avatar'),
    phone :18052906008+
      6
  },
  {
    name: '白山羊',
    price: 20,
    image: $r('app.media.shanyang2'),
    count: '300',
    weight:'100',
    avatar:$r('app.media.avatar'),
    phone :18052906008
  },
  {
    name: '白山羊',
    price: 20,
    image: $r('app.media.shanyang2'),
    count: '300',
    weight:'100',
    avatar:$r('app.media.avatar'),
    phone :18052906008
  },
  {
    name: '白山羊',
    price: 20,
    image: $r('app.media.shanyang2'),
    count: '300',
    weight:'100',
    avatar:$r('app.media.avatar'),
    phone :18052906008
  },

]