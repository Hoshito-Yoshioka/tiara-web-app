/** 画面上の座標（px） */
export interface Point {
  x: number
  y: number
}

/** スワイプとみなす横方向の最小移動量（px） */
export const SWIPE_THRESHOLD_PX = 40

/**
 * タッチの開始点と終了点から、ギャラリーの移動方向を判定する。
 * 左スワイプ = 次へ（+1）、右スワイプ = 前へ（-1）、それ以外（タップ・縦方向の移動）= 0。
 */
export function resolveSwipeStep(
  start: Point,
  end: Point,
  threshold: number = SWIPE_THRESHOLD_PX
): -1 | 0 | 1 {
  const dx = end.x - start.x
  const dy = end.y - start.y
  if (Math.abs(dx) < threshold || Math.abs(dx) <= Math.abs(dy)) return 0
  return dx < 0 ? 1 : -1
}
