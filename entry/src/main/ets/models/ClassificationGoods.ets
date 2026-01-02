export class ClassificationGoods{
  id?: number
  name: string = ''
  image: ResourceStr = ''
  index?: number
}

export const commodity1: ClassificationGoods[] = [
  {
    name: '黑山羊',
    image: $r('app.media.shanyang'),
  },
  {
    name: '白山羊',
    image: $r('app.media.shanyang2'),
  },
  {
    name: '公牛',
    image: $r('app.media.niu1'),
  },
  {
    name: '母牛',
    image: $r('app.media.niu2'),

  },
  {
    name: '白山羊',
    image: $r('app.media.shanyang2'),
  },
  {
    name: '公牛',
    image: $r('app.media.niu1'),
  },

]

export const commodity2: ClassificationGoods[] = [
  {
    name: '黑山羊',
    image: $r('app.media.shanyang'),
    index: 1,
  },
  {
    name: '白山羊',
    image: $r('app.media.shanyang2'),
    index: 2,
  },
  {
    name: '公牛',
    image: $r('app.media.niu1'),
    index: 3,
  },
  {
    name: '母牛',
    image: $r('app.media.niu2'),
    index: 4,

  },
  {
    name: '白山羊',
    image: $r('app.media.shanyang2'),
    index: 5,
  },
  {
    name: '公牛',
    image: $r('app.media.niu1'),
    index: 6,
  },
  {
    name: '公牛',
    image: $r('app.media.niu1'),
    index: 7,
  },
  {
    name: '公牛',
    image: $r('app.media.niu1'),
    index: 8,
  },
  {
    name: '公牛',
    image: $r('app.media.niu1'),
    index: 9,
  },

]