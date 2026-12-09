import { existsSync, statSync } from 'node:fs'
import { resolve } from 'node:path'
import { describe, it, expect } from 'vitest'
import { MENU_IMAGES } from '@/lib/menuImages'

/** メニュー表画像の機械検証（spec: menu-price-update R4） */
const PUBLIC_DIR = resolve(__dirname, '../../public')
const MAX_BYTES = 200 * 1024
const MAX_LONG_SIDE = 1600

describe('MENU_IMAGES', () => {
  it('メニュー表の画像 6 枚を定義している', () => {
    expect(MENU_IMAGES).toHaveLength(6)
  })

  it('各画像のファイルが public 配下に実在し 200KB 以下である', () => {
    for (const image of MENU_IMAGES) {
      const filePath = resolve(PUBLIC_DIR, `.${image.src}`)
      expect(existsSync(filePath), `${image.src} が存在すること`).toBe(true)
      expect(statSync(filePath).size, `${image.src} のサイズ`).toBeLessThanOrEqual(MAX_BYTES)
    }
  })

  it('各画像の長辺が 1,600px 以下で、縦長である', () => {
    for (const image of MENU_IMAGES) {
      expect(Math.max(image.width, image.height), image.src).toBeLessThanOrEqual(MAX_LONG_SIDE)
      expect(image.height, image.src).toBeGreaterThan(image.width)
    }
  })

  it('src と alt が空でなく重複しない', () => {
    for (const image of MENU_IMAGES) {
      expect(image.src).toMatch(/^\/menu\/menu-[a-z0-9-]+\.jpg$/)
      expect(image.alt.length).toBeGreaterThan(0)
    }
    expect(new Set(MENU_IMAGES.map((i) => i.src)).size).toBe(MENU_IMAGES.length)
    expect(new Set(MENU_IMAGES.map((i) => i.alt)).size).toBe(MENU_IMAGES.length)
  })
})
