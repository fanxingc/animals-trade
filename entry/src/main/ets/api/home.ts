import { http } from '../utils/http'
import type { HomeData,GoodsList, TopCarouselList} from '../models/Homedata'

export const getHomeDataApi = (): Promise<HomeData> => {
  return http.get<HomeData>('')
}

export const getGoodsDataApi = (): Promise<GoodsList>  => {
  return http.get<GoodsList>('')
}

export const getCarouselDataApi = (): Promise<TopCarouselList>  => {
  return http.get<TopCarouselList>('')
}
