" 開いたときに自動で操作ヘルプを下に表示
autocmd VimEnter * call ShowQuickHelp()

function! ShowQuickHelp()
    botright 8new
    setlocal buftype=nofile bufhidden=wipe noswapfile
    call setline(1, [
        \ '=== Vim 基本操作ガイド ===',
        \ '[入力] i: 編集モード開始 / Esc: ノーマルモードに戻る',
        \ '[保存・終了] :w (保存) / :q (終了) / :wq (保存して終了) / :q! (保存せず強制終了)',
        \ '[移動] hjkl (左・下・上・右) または矢印キー',
        \ '[消去] x (1文字削除) / dd (1行削除) / u (元に戻す/Undo)',
        \ '[画面移動] Ctrl+w -> k (上の編集エリアに戻る)'
        \ ])
    setlocal readonly nomodifiable
    " 最初にカーソルを上の編集エリアに移動させる
    wincmd k
endfunction