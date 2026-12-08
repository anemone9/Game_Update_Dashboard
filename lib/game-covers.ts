export const WUTHERING_WAVES_COVER = '/wuthering-waves.jpg'

const defaultCovers: Record<string, string> = {
  鸣潮: WUTHERING_WAVES_COVER,
  三角洲行动: '/delta-force.jpg',
  异环: '/yihuan.jpg',
  无畏契约: '/valorant.jpg',
  CS2: '/cs2.jpg',
}

const legacyDeltaCover = 'https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/2507950/header.jpg'

export function getDefaultGameCover(name: string) {
  return defaultCovers[name] ?? '/delta-force.svg'
}

export function getGameCover(name: string, coverImage?: string | null) {
  if (name === '三角洲行动' && (coverImage === legacyDeltaCover || coverImage === '/delta-force.svg')) {
    return getDefaultGameCover(name)
  }

  return coverImage || getDefaultGameCover(name)
}
