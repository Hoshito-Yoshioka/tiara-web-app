<script setup lang="ts">
  import { computed, ref } from 'vue'
  import {
    DialogClose,
    DialogContent,
    DialogDescription,
    DialogOverlay,
    DialogPortal,
    DialogRoot,
    DialogTitle,
  } from 'radix-vue'
  import { ChevronLeft, ChevronRight, X } from 'lucide-vue-next'
  import type { MenuImage } from '@/lib/menuImages'
  import { resolveSwipeStep, type Point } from '@/lib/swipe'

  /**
   * メニュー表画像のギャラリー。
   * サムネイルをグリッド表示し、クリックで拡大表示（ダイアログ）する。
   * 拡大表示中は左右のボタン・←/→ キー・スワイプで前後の画像へ移動できる。
   * フォーカストラップと Esc での閉じる操作は radix-vue の Dialog に任せる。
   */
  const props = defineProps<{ images: readonly MenuImage[] }>()

  /** 拡大表示中の画像のインデックス。null は閉じている状態 */
  const activeIndex = ref<number | null>(null)

  const activeImage = computed(() =>
    activeIndex.value === null ? null : (props.images[activeIndex.value] ?? null)
  )

  const isOpen = computed({
    get: () => activeIndex.value !== null,
    set: (open: boolean) => {
      if (!open) activeIndex.value = null
    },
  })

  /** 前後の画像へ移動する（端では反対側へ循環） */
  function move(step: number) {
    if (activeIndex.value === null) return
    const count = props.images.length
    activeIndex.value = (activeIndex.value + step + count) % count
  }

  /** スワイプの開始点。null は追跡していない状態（2 本指の操作中など） */
  let swipeStart: Point | null = null

  function onTouchStart(event: TouchEvent) {
    // ピンチ操作（2 本指）と、拡大中の画像の移動（パン）はスワイプとして扱わない
    const isZoomed = (window.visualViewport?.scale ?? 1) > 1.01
    if (event.touches.length !== 1 || isZoomed) {
      swipeStart = null
      return
    }
    swipeStart = { x: event.touches[0].clientX, y: event.touches[0].clientY }
  }

  function onTouchEnd(event: TouchEvent) {
    const touch = event.changedTouches[0]
    if (!swipeStart || !touch) return
    const step = resolveSwipeStep(swipeStart, { x: touch.clientX, y: touch.clientY })
    swipeStart = null
    if (step !== 0) move(step)
  }
</script>

<template>
  <div>
    <ul class="grid grid-cols-2 md:grid-cols-3 gap-3 md:gap-4">
      <li v-for="(image, idx) in images" :key="image.src">
        <button
          type="button"
          class="group block w-full border border-border bg-card overflow-hidden transition-colors duration-300 hover:border-primary focus-visible:outline focus-visible:outline-2 focus-visible:outline-primary"
          :aria-label="`${image.alt}を拡大表示`"
          @click="activeIndex = idx"
        >
          <img
            :src="image.src"
            :alt="image.alt"
            :width="image.width"
            :height="image.height"
            loading="lazy"
            decoding="async"
            class="block w-full h-auto transition-opacity duration-300 group-hover:opacity-90"
          />
        </button>
      </li>
    </ul>

    <DialogRoot v-model:open="isOpen">
      <DialogPortal>
        <DialogOverlay class="fixed inset-0 z-[100] bg-black/85" />
        <DialogContent
          class="fixed inset-0 z-[101] flex items-center justify-center p-3 md:p-8 focus:outline-none"
          @keydown.left.prevent="move(-1)"
          @keydown.right.prevent="move(1)"
          @click.self="isOpen = false"
          @touchstart.passive="onTouchStart"
          @touchend.passive="onTouchEnd"
          @touchcancel.passive="swipeStart = null"
        >
          <DialogTitle class="sr-only">メニュー表</DialogTitle>
          <DialogDescription class="sr-only">
            {{ activeImage?.alt }}（{{ (activeIndex ?? 0) + 1 }} / {{ images.length }}）
          </DialogDescription>

          <img
            v-if="activeImage"
            :src="activeImage.src"
            :alt="activeImage.alt"
            :width="activeImage.width"
            :height="activeImage.height"
            draggable="false"
            class="block max-h-full max-w-full w-auto h-auto object-contain select-none"
          />

          <button
            type="button"
            class="absolute left-2 md:left-6 top-1/2 -translate-y-1/2 p-2 bg-black/50 text-white transition-colors hover:bg-black/70"
            aria-label="前の画像"
            @click="move(-1)"
          >
            <ChevronLeft class="w-6 h-6" />
          </button>
          <button
            type="button"
            class="absolute right-2 md:right-6 top-1/2 -translate-y-1/2 p-2 bg-black/50 text-white transition-colors hover:bg-black/70"
            aria-label="次の画像"
            @click="move(1)"
          >
            <ChevronRight class="w-6 h-6" />
          </button>
          <DialogClose
            class="absolute right-2 md:right-6 top-2 md:top-6 p-2 bg-black/50 text-white transition-colors hover:bg-black/70"
            aria-label="閉じる"
          >
            <X class="w-6 h-6" />
          </DialogClose>
        </DialogContent>
      </DialogPortal>
    </DialogRoot>
  </div>
</template>
