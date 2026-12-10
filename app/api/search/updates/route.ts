import { NextRequest, NextResponse } from 'next/server'
import { prisma } from '@/lib/prisma'

export async function GET(request: NextRequest) {
  const query = request.nextUrl.searchParams.get('q')?.trim()
  if (!query) return NextResponse.json([])
  if (query.length > 120 || query.includes('\0')) {
    return NextResponse.json({ error: '无效的搜索关键词' }, { status: 400 })
  }

  // Prisma's contains uses LIKE. Escape its pattern characters for literal search.
  const contains = query.replace(/[\\%_]/g, '\\$&')
  const updates = await prisma.update.findMany({
    where: {
      releaseDate: { lte: new Date() },
      OR: [
        { version: { contains, mode: 'insensitive' } },
        { summary: { contains, mode: 'insensitive' } },
      ],
    },
    orderBy: [{ releaseDate: 'desc' }, { id: 'asc' }],
    select: {
      id: true,
      gameId: true,
      version: true,
      summary: true,
      releaseDate: true,
      game: { select: { name: true } },
    },
  })

  return NextResponse.json(updates)
}
