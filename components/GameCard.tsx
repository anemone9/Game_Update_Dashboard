'use client'

import { useEffect, useState } from 'react'
import Link from 'next/link'
import { ArrowUpRight, Heart } from 'lucide-react'

interface Game {
  id: string
  name: string
  description?: string | null
  coverImage?: string | null
  currentVersion?: string | null
  updates: {
    version?: string | null
    summary: string
    releaseDate: string | Date
  }[]
}

interface GameCardProps {
  game: Game
  index?: number
}

const fallbackCoverImages: Record<string, string> = {
  鸣潮: '/wuthering-waves.jpg',
  异环: '/yihuan.jpg',
  无畏契约: '/valorant.jpg',
  CS2: '/cs2.jpg',
}

function getFallbackCoverImage(gameName: string) {
  return fallbackCoverImages[gameName] ?? '/delta-force.svg'
}

function readFavorites() {
  return JSON.parse(localStorage.getItem('favorites') || '[]') as string[]
}

function broadcastFavorites(favorites: string[]) {
  window.dispatchEvent(new CustomEvent('favorites-updated', { detail: { favorites } }))
}

export default function GameCard({ game, index = 0 }: GameCardProps) {
  const [isFavorite, setIsFavorite] = useState(false)
  const [countdown, setCountdown] = useState('')
  const [showTooltip, setShowTooltip] = useState(false)
  const [isPopping, setIsPopping] = useState(false)
  const [imageSrc, setImageSrc] = useState(game.coverImage || getFallbackCoverImage(game.name))

  const latestUpdate = game.updates[0]

  useEffect(() => {
    setImageSrc(game.coverImage || getFallbackCoverImage(game.name))
  }, [game.coverImage, game.name])

  useEffect(() => {
    const syncFavorite = () => setIsFavorite(readFavorites().includes(game.id))

    const handleFavoritesUpdated = (event: Event) => {
      const customEvent = event as CustomEvent<{ favorites?: string[] }>
      setIsFavorite((customEvent.detail?.favorites ?? readFavorites()).includes(game.id))
    }

    const handleStorage = (event: StorageEvent) => {
      if (event.key === 'favorites') syncFavorite()
    }

    syncFavorite()
    window.addEventListener('favorites-updated', handleFavoritesUpdated)
    window.addEventListener('storage', handleStorage)

    return () => {
      window.removeEventListener('favorites-updated', handleFavoritesUpdated)
      window.removeEventListener('storage', handleStorage)
    }
  }, [game.id])

  useEffect(() => {
    if (!latestUpdate) {
      setCountdown('暂无更新')
      return
    }

    const nextUpdate = new Date(latestUpdate.releaseDate)
    const updateCountdown = () => {
      const diff = nextUpdate.getTime() - Date.now()

      if (diff <= 0) {
        setCountdown('已更新')
        return
      }

      const days = Math.floor(diff / 86400000)
      const hours = Math.floor((diff % 86400000) / 3600000)
      const minutes = Math.floor((diff % 3600000) / 60000)
      setCountdown(`倒计时 ${days}天 ${hours}小时 ${minutes}分钟`)
    }

    updateCountdown()
    const interval = window.setInterval(updateCountdown, 60000)
    return () => window.clearInterval(interval)
  }, [latestUpdate])

  const toggleFavorite = () => {
    const favorites = readFavorites()
    const nextFavorites = isFavorite ? favorites.filter((id) => id !== game.id) : [...favorites, game.id]

    localStorage.setItem('favorites', JSON.stringify(nextFavorites))
    broadcastFavorites(nextFavorites)
    setIsFavorite(!isFavorite)
    setShowTooltip(!isFavorite)
    setIsPopping(true)

    window.setTimeout(() => setIsPopping(false), 260)
    if (!isFavorite) window.setTimeout(() => setShowTooltip(false), 1400)
  }

  const handleImageError = () => {
    const fallback = getFallbackCoverImage(game.name)
    if (imageSrc !== fallback) setImageSrc(fallback)
  }

  return (
    <article
      className="game-card liquid-glass portal-reveal group flex min-w-0 flex-col"
      style={{ animationDelay: `${Math.min(index, 5) * 70}ms` }}
    >
      <div className="relative aspect-[16/9] overflow-hidden bg-zinc-900">
        <img
          src={imageSrc}
          alt={game.name}
          className="h-full w-full object-cover transition duration-700 group-hover:scale-[1.035]"
          onError={handleImageError}
        />
        <div className="absolute inset-0 bg-black/15" />

        {countdown ? (
          <div className="absolute left-3 top-3 rounded-full bg-black/70 px-3 py-1.5 text-xs font-medium text-white backdrop-blur">
            {countdown}
          </div>
        ) : null}

        <div className="absolute right-3 top-3">
          <button
            onClick={toggleFavorite}
            onMouseEnter={() => isFavorite && setShowTooltip(true)}
            onMouseLeave={() => setShowTooltip(false)}
            className={`grid h-10 w-10 place-items-center rounded-full border border-white/15 bg-black/70 backdrop-blur transition ${
              isFavorite ? 'text-[#ff6b5b]' : 'text-white hover:text-[#ff6b5b]'
            } ${isPopping ? 'scale-125' : 'scale-100'}`}
            aria-label={isFavorite ? '取消收藏该游戏' : '收藏游戏'}
            title={isFavorite ? '取消收藏' : '收藏游戏'}
          >
            <Heart size={18} fill={isFavorite ? 'currentColor' : 'none'} />
          </button>

          {showTooltip && isFavorite ? (
            <span className="absolute right-0 top-full z-10 mt-2 whitespace-nowrap rounded bg-white px-2.5 py-1 text-xs font-medium text-black">
              已收藏
            </span>
          ) : null}
        </div>
      </div>

      <div className="game-card-content relative isolate flex min-w-0 flex-1 flex-col overflow-hidden p-5 [overflow-wrap:anywhere] sm:p-6">
        <img
          src={imageSrc}
          alt=""
          aria-hidden="true"
          className="game-card-reflection pointer-events-none absolute inset-0 -z-20 h-full w-full object-cover"
          onError={handleImageError}
        />
        <h3 className="text-2xl font-semibold text-white">{game.name}</h3>
        <p className="mt-2 text-sm leading-6 text-zinc-300">当前版本 · {game.currentVersion || '待补充'}</p>

        {latestUpdate?.version ? (
          <p className="mt-4 text-xs font-medium text-[#d7ff3f]">{latestUpdate.version}</p>
        ) : null}

        <p className="mt-3 whitespace-pre-line border-l-2 border-[#d7ff3f]/70 pl-3 text-sm leading-6 text-zinc-100">
          {latestUpdate?.summary.trim() ? latestUpdate.summary : '暂无更新摘要'}
        </p>

        <div className="mt-auto pt-5">
          <div className="flex justify-end border-t border-white/15 pt-4">
            <Link
              href={`/games/${game.id}`}
              className="inline-flex min-h-11 items-center gap-2 rounded-full border border-white/25 bg-white/10 px-4 text-sm font-semibold text-white shadow-sm transition hover:border-white/40 hover:bg-white/20 focus-visible:outline focus-visible:outline-2 focus-visible:outline-[#d7ff3f]"
            >
              查看详情
              <ArrowUpRight size={16} />
            </Link>
          </div>
        </div>
      </div>
    </article>
  )
}
