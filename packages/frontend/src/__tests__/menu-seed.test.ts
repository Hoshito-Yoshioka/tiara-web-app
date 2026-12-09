import { readFileSync } from 'node:fs'
import { resolve } from 'node:path'
import { describe, it, expect } from 'vitest'

/**
 * メニューのシード SQL の機械検証（spec: menu-price-update R1 / R2）。
 * seed.sql（開発用）と menu_seed.sql（入れ替え用）が同じメニューを定義していることと、
 * メニュー表の画像どおりの内容であることを確認する。
 */
const MIGRATIONS_DIR = resolve(__dirname, '../../../backend/migrations')
const CATEGORY_ID_PATTERN = 'c1eebc99-9c0b-4ef8-bb6d-6bb9bd380a\\d{2}'

interface Category {
  id: string
  name: string
  description: string
  sortOrder: number
}

interface Item {
  categoryId: string
  name: string
  price: string
  description: string
  sortOrder: number
}

function parseMenu(fileName: string): { categories: Category[]; items: Item[] } {
  const sql = readFileSync(resolve(MIGRATIONS_DIR, fileName), 'utf8')
  const categories: Category[] = []
  const items: Item[] = []

  const categoryRow = new RegExp(
    `\\('(${CATEGORY_ID_PATTERN})', '([^']*)', '([^']*)', (\\d+)\\)`,
    'g'
  )
  for (const m of sql.matchAll(categoryRow)) {
    categories.push({ id: m[1], name: m[2], description: m[3], sortOrder: Number(m[4]) })
  }

  const itemRow = new RegExp(
    `\\('(${CATEGORY_ID_PATTERN})', '([^']*)', '([^']*)', '([^']*)', (\\d+)\\)`,
    'g'
  )
  for (const m of sql.matchAll(itemRow)) {
    items.push({
      categoryId: m[1],
      name: m[2],
      price: m[3],
      description: m[4],
      sortOrder: Number(m[5]),
    })
  }

  return { categories, items }
}

describe('メニューのシード SQL', () => {
  const seed = parseMenu('seed.sql')
  const replace = parseMenu('menu_seed.sql')

  /** カテゴリ名と品目名から価格を引く */
  function priceOf(categoryName: string, itemName: string): string | undefined {
    const category = replace.categories.find((c) => c.name === categoryName)
    return replace.items.find((i) => i.categoryId === category?.id && i.name === itemName)?.price
  }

  it('seed.sql と menu_seed.sql のカテゴリ・品目が一致する', () => {
    expect(seed.categories).toEqual(replace.categories)
    expect(seed.items).toEqual(replace.items)
  })

  it('16 カテゴリ・58 品目である', () => {
    expect(replace.categories).toHaveLength(16)
    expect(replace.items).toHaveLength(58)
  })

  it('カテゴリが画像の並び順どおりである', () => {
    const names = [...replace.categories]
      .sort((a, b) => a.sortOrder - b.sortOrder)
      .map((c) => c.name)
    expect(names).toEqual([
      'System',
      '焼酎',
      '日本酒',
      'ウイスキー',
      'ブランデー',
      'Champagne / MOET',
      'Champagne / Veuve Clicquot',
      'Champagne / Don Perignon',
      'Champagne / Soumei',
      'Champagne / Belle Epoque',
      'Champagne / Angel',
      'Champagne / Armand',
      'Champagne / MAVAM',
      '白ワイン',
      '赤ワイン',
      'Shot',
    ])
  })

  it('カテゴリごとの品目数が画像と一致する', () => {
    const counts = [...replace.categories]
      .sort((a, b) => a.sortOrder - b.sortOrder)
      .map((c) => replace.items.filter((i) => i.categoryId === c.id).length)
    expect(counts).toEqual([7, 7, 1, 8, 2, 6, 5, 4, 3, 2, 2, 4, 1, 1, 2, 3])
  })

  it('同一カテゴリ内で品目名と並び順が重複しない', () => {
    for (const category of replace.categories) {
      const items = replace.items.filter((i) => i.categoryId === category.id)
      expect(new Set(items.map((i) => i.name)).size, category.name).toBe(items.length)
      expect(new Set(items.map((i) => i.sortOrder)).size, category.name).toBe(items.length)
    }
  })

  it('System の料金が画像と一致する', () => {
    expect(priceOf('System', 'セット料金 20:00〜')).toBe('¥4,000')
    expect(priceOf('System', 'セット料金 22:00〜LAST')).toBe('¥5,000')
    expect(priceOf('System', '指名料')).toBe('¥1,500')
    expect(priceOf('System', '場内指名')).toBe('¥2,000')
    expect(priceOf('System', 'シングル料金')).toBe('¥1,000')
    expect(priceOf('System', 'Lドリンク')).toBe('¥1,000〜')
    expect(priceOf('System', '同伴料')).toBe('¥3,000')
    const system = replace.categories.find((c) => c.name === 'System')
    expect(system?.description).toContain('60分')
    expect(system?.description).toContain('30分')
  })

  it('代表的なボトルの料金が画像と一致する', () => {
    expect(priceOf('焼酎', '吉四六')).toBe('¥10,000')
    expect(priceOf('日本酒', '澪')).toBe('¥4,000')
    expect(priceOf('ウイスキー', '山崎')).toBe('¥60,000')
    expect(priceOf('ブランデー', 'ヘネシーXO')).toBe('¥80,000')
    // 画像の「¥2,3000」は誤植。確認済みの ¥23,000 で登録する
    expect(priceOf('Champagne / MOET', 'モエ白')).toBe('¥23,000')
    expect(priceOf('Champagne / Veuve Clicquot', 'ヴーヴリッチロゼ')).toBe('¥40,000')
    expect(priceOf('Champagne / Don Perignon', 'ラベイ')).toBe('ASK')
    expect(priceOf('Champagne / Soumei', 'ロゼ')).toBe('¥160,000')
    expect(priceOf('Champagne / Belle Epoque', 'ロゼ')).toBe('¥230,000')
    expect(priceOf('Champagne / Angel', 'その他各種')).toBe('ASK')
    expect(priceOf('Champagne / Armand', 'シルバー')).toBe('¥500,000')
    expect(priceOf('Champagne / MAVAM', '各種')).toBe('¥12,000')
    expect(priceOf('赤ワイン', 'オーパスワン')).toBe('¥250,000')
    expect(priceOf('Shot', 'コカボム')).toBe('¥3,500')
  })

  it('画像に載っていない旧メニューが含まれない', () => {
    const removed = [
      'セット料金（60分）',
      '延長（30分）',
      'VIP席料金',
      'ハウスボトル',
      'ソフトドリンク',
      'キャストドリンク',
      'シャンパン（グラス）',
      'シャンパン（ボトル）',
      'ワイン（ボトル）',
      'プレミアムボトル',
      'フルーツ盛り合わせ',
      'ミックスナッツ',
      'チーズ盛り合わせ',
      'チョコレートアソート',
    ]
    const itemNames = replace.items.map((i) => i.name)
    for (const name of removed) {
      expect(itemNames, name).not.toContain(name)
    }
    const categoryNames = replace.categories.map((c) => c.name)
    for (const name of ['Drinks', 'Bottle', 'Food']) {
      expect(categoryNames, name).not.toContain(name)
    }
  })

  it('menu_seed.sql は既存メニューを削除してから投入するトランザクションである', () => {
    const sql = readFileSync(resolve(MIGRATIONS_DIR, 'menu_seed.sql'), 'utf8')
    const begin = sql.indexOf('BEGIN;')
    const del = sql.indexOf('DELETE FROM menu_categories;')
    const insert = sql.indexOf('INSERT INTO menu_categories')
    const commit = sql.indexOf('COMMIT;')
    expect(begin).toBeGreaterThanOrEqual(0)
    expect(del).toBeGreaterThan(begin)
    expect(insert).toBeGreaterThan(del)
    expect(commit).toBeGreaterThan(insert)
  })
})
