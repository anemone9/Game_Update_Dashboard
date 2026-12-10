'use client'

import { useEffect, useState } from 'react'
import Link from 'next/link'
import { ArrowUpRight } from 'lucide-react'

interface SearchResult {
  id: string
  gameId: string
  version: string | null
  summary: string
  releaseDate: string
  game: { name: string }
}

const dateFormat = new Intl.DateTimeFormat('zh-CN', { timeZone: 'Asia/Shanghai' })

export default function UpdateSearchResults({ query }: { query: string }) {
  const [results, setResults] = useState<SearchResult[] | null>(null)
  const [failed, setFailed] = useState(false)

  useEffect(() => {
    const controller = new AbortController()
    const timeout = window.setTimeout(async () => {
      try {
        const response = await fetch(`/api/search/updates?${new URLSearchParams({ q: query })}`, {
          signal: controller.signal,
        })
        if (!response.ok) throw new Error('Update search failed')
        const matches: SearchResult[] = await response.json()
        if (!controller.signal.aborted) setResults(matches)
      } catch {
        if (!controller.signal.aborted) setFailed(true)
      }
    }, 250)

    return () => {
      window.clearTimeout(timeout)
      controller.abort()
    }
  }, [query])

  return (
    <section aria-labelledby="update-search-title" className="space-y-3">
      <div className="flex flex-wrap items-baseline gap-x-3 gap-y-1">
        <h3 id="update-search-title" className="text-xl font-semibold text-white">历史更新</h3>
        <p role="status" className="text-sm text-zinc-400">
          {failed ? '搜索暂时不可用，请稍后重试。' : results === null ? '正在搜索…' : results.length ? `找到 ${results.length} 条记录` : '没有找到相关更新记录'}
        </p>
      </div>
      {results && results.length > 0 && (
        <ul className="space-y-3">
          {results.map((update) => (
            <li key={update.id} className="liquid-glass min-w-0 rounded-xl p-4 sm:p-5">
              <p className="flex flex-wrap items-baseline gap-x-3 gap-y-1 text-sm text-zinc-400">
                <span className="font-medium text-[#d7ff3f]">{update.game.name}</span>
                <time dateTime={update.releaseDate}>{dateFormat.format(new Date(update.releaseDate))}</time>
              </p>
              <h4 className="mt-2 font-semibold text-white [overflow-wrap:anywhere]">
                <Link
                  href={`/games/${update.gameId}#update-${update.id}`}
                  prefetch={false}
                  className="inline-flex max-w-full items-start gap-2 rounded-sm hover:text-[#d7ff3f] focus-visible:outline-[#d7ff3f]"
                >
                  <span className="min-w-0">{update.version || '版本更新'}</span>
                  <ArrowUpRight aria-hidden="true" className="mt-1 shrink-0" size={16} />
                </Link>
              </h4>
              <p className="mt-2 whitespace-pre-wrap text-sm leading-7 text-zinc-300 [overflow-wrap:anywhere]">{update.summary}</p>
            </li>
          ))}
        </ul>
      )}
    </section>
  )
}
