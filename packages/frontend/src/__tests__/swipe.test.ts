import { describe, it, expect } from 'vitest'
import { resolveSwipeStep } from '@/lib/swipe'

/** スワイプ判定の検証（spec: menu-price-update R6.2） */
describe('resolveSwipeStep', () => {
  it('左へ十分にスワイプすると次の画像（+1）', () => {
    expect(resolveSwipeStep({ x: 300, y: 200 }, { x: 200, y: 210 })).toBe(1)
  })

  it('右へ十分にスワイプすると前の画像（-1）', () => {
    expect(resolveSwipeStep({ x: 100, y: 200 }, { x: 220, y: 190 })).toBe(-1)
  })

  it('移動量がしきい値未満なら移動しない（タップ扱い）', () => {
    expect(resolveSwipeStep({ x: 100, y: 200 }, { x: 130, y: 200 })).toBe(0)
    expect(resolveSwipeStep({ x: 100, y: 200 }, { x: 100, y: 200 })).toBe(0)
  })

  it('縦方向の移動が主なら移動しない', () => {
    expect(resolveSwipeStep({ x: 100, y: 100 }, { x: 170, y: 300 })).toBe(0)
  })

  it('しきい値を指定できる', () => {
    expect(resolveSwipeStep({ x: 100, y: 0 }, { x: 70, y: 0 }, 20)).toBe(1)
  })
})
