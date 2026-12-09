/**
 * Price ページに掲載するメニュー表画像の一覧（spec: menu-price-update）。
 * 実体は public/menu/ 配下の静的ファイル。width / height はレイアウトシフト防止のため実寸を指定する。
 * 画像を差し替えるときは、同じパスに上書きして width / height を更新する。
 */
export interface MenuImage {
  /** サイトルートからのパス */
  src: string
  /** 代替テキスト */
  alt: string
  /** 実寸の幅（px） */
  width: number
  /** 実寸の高さ（px） */
  height: number
}

export const MENU_IMAGES: readonly MenuImage[] = [
  {
    src: '/menu/menu-system.jpg',
    alt: 'システム料金表（セット料金・指名料・同伴料）',
    width: 1073,
    height: 1512,
  },
  {
    src: '/menu/menu-shochu-sake.jpg',
    alt: '焼酎・日本酒のメニュー表',
    width: 1074,
    height: 1514,
  },
  {
    src: '/menu/menu-whiskey-brandy.jpg',
    alt: 'ウイスキー・ブランデーのメニュー表',
    width: 1069,
    height: 1519,
  },
  {
    src: '/menu/menu-champagne-1.jpg',
    alt: 'シャンパンのメニュー表（モエ・ヴーヴクリコ・ドンペリニヨン）',
    width: 1076,
    height: 1519,
  },
  {
    src: '/menu/menu-champagne-2.jpg',
    alt: 'シャンパンのメニュー表（ソウメイ・ベルエポック・エンジェル・アルマンド・マバム）',
    width: 1082,
    height: 1513,
  },
  {
    src: '/menu/menu-wine-other.jpg',
    alt: 'ワイン・ショットのメニュー表',
    width: 1073,
    height: 1519,
  },
]
