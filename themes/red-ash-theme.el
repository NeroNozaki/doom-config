;;; red-ash-theme.el --- Theme based on the Red Ash palette -*- lexical-binding: t -*-

;; Copyright (C) 2025

;; Author: NeroNozaki
;; Version: 1.3
;; Package-Requires: ((emacs "24.1"))
;; Keywords: faces

;;; Commentary:

;; A theme built around the Red Ash definition:
;; - Black/grey/white and red are the primary colors
;; - Gold, orange and blue are supporting accents only
;; - Syntax colors follow the explicit Red Ash syntax palette
;; - Eglot semantic/diagnostic faces use the same syntax and LSP rules
;; - Red marks active UI, grey marks inactive UI, gold marks hovers/copying
;;
;; Extras:
;; - Better source block distinction
;; - Improved text visibility when selected
;; - Refined org-mode styling with hidden asterisks
;; - Enhanced contrast and readability
;; - Seamless integration of source blocks with consistent styling

;;; Code:

(deftheme red-ash "Theme based on the Red Ash palette and design rules.")

(let* (;; Black and grey family
       (black             "#080808")
       (dark              "#151515")
       (charcoal          "#222222")
       (surface           "#303030")
       (grey              "#484848")
       (mid-grey          "#707070")
       (light-grey        "#A0A0A0")
       (off-white         "#D4D4D4")
       (regular           "#f2f4f5")
       ;; Reds
       (deep-red          "#450A10")
       (dark-red          "#76101C")
       (crimson           "#A71929")
       (scarlet           "#D32238")
       (primary-red       "#EF263F")
       (bright-red        "#FF4055")
       (light-red         "#FF6677")
       (pale-red          "#FFADB5")
       ;; Supporting colors: blue
       (baby-blue         "#82aaff")
       (aquamarine        "#00E5FF")
       ;; Supporting colors: green
       (green             "#55C878")
       (lime              "#7BE495")
       ;; Supporting colors: yellow/gold
       (yellow-muted      "#DDBB55")
       (gold              "#E6B800")
       (gold-bright       "#ffd700")
       ;; Supporting colors: orange
       (orange-muted      "#e87545")
       (orange-strong     "#e84302")
       ;; Supporting colors: purple/pink
       (purple-dark       "#B18ADB")
       (purple-bright     "#C9A8EB")
       (pink-bright       "#f973f0")
       ;; Editor
       (cursor-text       "#1c1c1c")
       (selection-bg      "#2A2A2A")
       (selection-fg      "#D4D4D4")
       (highlight-bg      "#484848")
       (copy-highlight    "#E6B800")
       (search-selected   "#00E5FF")
       (search-unselected "#D32238")
       ;; Evil/Nvim modeline
       (normal-mode       "#D32238")
       (insert-mode       "#55C878")
       (command-mode      "#82aaff")
       (visual-mode       "#B18ADB")
       (replace-mode      "#E87545")
       (mode-info         "#f2f4f5")
       (inactive-fg       "#A0A0A0")
       (inactive-bg       "#151515")
       ;; LSP diagnostics
       (lsp-error         "#D32238")
       (lsp-warning       "#E6B800")
       (lsp-info          "#82aaff")
       (lsp-hint          "#00E5FF")
       (lsp-todo          "#FF4055")
       ;; Syntax
       (types             orange-muted)
       (comments          yellow-muted)
       (builtins          crimson)
       (strings           green)
       (chars             lime)
       (variables         baby-blue)
       (numbers           pink-bright)
       (functions         purple-dark)
       (constants         purple-bright)
       (attributes        baby-blue)
       ;; Terminal
       (terminal-foreground regular)
       (terminal-background black)
       (terminal-cursor   gold)
       (terminal-cursor-text cursor-text)
       (term0             charcoal)
       (term1             scarlet)
       (term2             green)
       (term3             yellow-muted)
       (term4             baby-blue)
       (term5             purple-dark)
       (term6             aquamarine)
       (term7             off-white)
       (term8             mid-grey)
       (term9             bright-red)
       (term10            lime)
       (term11            gold-bright)
       (term12            baby-blue)
       (term13            pink-bright)
       (term14            aquamarine)
       (term15            regular))

  (custom-theme-set-faces
   'red-ash
   ;; Basic faces
   `(default ((t (:background ,terminal-background :foreground ,terminal-foreground))))
   `(cursor ((t (:background ,terminal-cursor :foreground ,terminal-cursor-text))))
   `(highlight ((t (:background ,highlight-bg :foreground ,'unspecified))))
   `(region ((t (:background ,selection-bg :foreground ,selection-fg :extend t))))
   `(secondary-selection ((t (:background ,selection-bg :foreground ,selection-fg :weight bold :extend t))))
   `(isearch ((t (:background ,search-selected :foreground ,black :weight bold))))
   `(lazy-highlight ((t (:background ,search-unselected :foreground ,regular))))
   `(vertical-border ((t (:foreground ,grey))))
   `(border ((t (:background ,grey :foreground ,grey))))
   `(fringe ((t (:background ,black :foreground ,mid-grey))))
   `(shadow ((t (:foreground ,light-grey))))
   `(link ((t (:foreground ,primary-red :underline t))))
   `(link-visited ((t (:foreground ,purple-dark :underline t))))
   `(button ((t (:foreground ,primary-red :weight bold :underline t))))
   `(button-pressed ((t (:foreground ,light-red :underline t))))
   `(success ((t (:foreground ,green))))
   `(warning ((t (:foreground ,lsp-warning))))
   `(error ((t (:foreground ,lsp-error))))
   `(match ((t (:background ,highlight-bg :foreground ,regular))))
   `(header-line ((t (:background ,dark :foreground ,regular :box (:line-width 1 :color ,primary-red)))))
   `(header-line-inactive ((t (:background ,inactive-bg :foreground ,inactive-fg :box (:line-width 1 :color ,grey)))))

   ;; Font-lock
   `(font-lock-builtin-face ((t (:foreground ,builtins :weight bold))))
   `(font-lock-comment-face ((t (:foreground ,comments :slant italic))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,comments :slant italic))))
   `(font-lock-constant-face ((t (:foreground ,constants :weight bold))))
   `(font-lock-doc-face ((t (:foreground ,light-grey :slant italic))))
   `(font-lock-function-name-face ((t (:foreground ,functions :weight bold))))
   `(font-lock-function-call-face ((t (:foreground ,functions))))
   `(font-lock-keyword-face ((t (:foreground ,primary-red :weight bold))))
   `(font-lock-number-face ((t (:foreground ,numbers))))
   `(font-lock-string-face ((t (:foreground ,strings))))
   `(font-lock-char-face ((t (:foreground ,chars))))
   `(font-lock-type-face ((t (:foreground ,types))))
   `(font-lock-variable-name-face ((t (:foreground ,variables))))
   `(font-lock-variable-use-face ((t (:foreground ,variables))))
   `(font-lock-property-name-face ((t (:foreground ,attributes))))
   `(font-lock-property-use-face ((t (:foreground ,attributes))))
   `(font-lock-warning-face ((t (:foreground ,lsp-warning :weight bold))))
   `(font-lock-preprocessor-face ((t (:foreground ,orange-strong))))
   `(font-lock-negation-char-face ((t (:foreground ,baby-blue))))

   ;; Show paren
   `(show-paren-match ((t (:background ,highlight-bg :foreground ,regular :weight bold))))
   `(show-paren-mismatch ((t (:background ,scarlet :foreground ,regular :weight bold))))

   ;; Mode line - active borders red, inactive borders grey
   `(mode-line ((t (:background ,surface :foreground ,mode-info
                               :box (:line-width 1 :color ,primary-red)))))
   `(mode-line-inactive ((t (:background ,inactive-bg :foreground ,inactive-fg
                                        :box (:line-width 1 :color ,grey)))))
   `(mode-line-buffer-id ((t (:foreground ,primary-red :weight bold))))
   `(mode-line-emphasis ((t (:foreground ,primary-red :weight bold))))
   `(mode-line-highlight ((t (:foreground ,light-red :weight bold))))

   ;; Doom modeline / Evil states
   `(doom-modeline-evil-normal-state ((t (:foreground ,normal-mode :weight bold))))
   `(doom-modeline-evil-insert-state ((t (:foreground ,insert-mode :weight bold))))
   `(doom-modeline-evil-emacs-state ((t (:foreground ,command-mode :weight bold))))
   `(doom-modeline-evil-motion-state ((t (:foreground ,inactive-fg :slant normal))))
   `(doom-modeline-evil-operator-state ((t (:foreground ,gold :weight bold))))
   `(doom-modeline-evil-visual-state ((t (:foreground ,visual-mode :weight bold))))
   `(doom-modeline-evil-replace-state ((t (:foreground ,replace-mode :weight bold))))
   `(doom-modeline-evil-user-state ((t (:foreground ,gold :weight bold))))
   `(doom-modeline-info ((t (:foreground ,lsp-info))))
   `(doom-modeline-warning ((t (:foreground ,lsp-warning))))
   `(doom-modeline-urgent ((t (:foreground ,lsp-error))))
   `(doom-modeline-buffer-modified ((t (:foreground ,lsp-warning :background unspecified :weight bold))))
   `(doom-modeline-bar ((t (:background ,primary-red))))
   `(doom-modeline-bar-inactive ((t (:background ,grey))))

   ;; copied/deleted text regions
   `(evil-goggles-default-face ((t (:background ,copy-highlight :foreground ,black))))
   `(evil-goggles-delete-face ((t (:background ,copy-highlight :foreground ,black))))
   `(evil-goggles-yank-face ((t (:background ,copy-highlight :foreground ,black))))
   `(evil-goggles-change-face ((t (:background ,copy-highlight :foreground ,black))))
   `(evil-goggles-paste-face ((t (:background ,copy-highlight :foreground ,black))))

   ;; Improved Source blocks - make them integrated with the theme
   `(org-block ((t (:background ,dark :foreground ,regular :extend t :inherit fixed-pitch))))
   `(org-block-begin-line ((t (:background ,dark :foreground ,orange-muted :extend t :slant italic :inherit fixed-pitch))))
   `(org-block-end-line ((t (:background ,dark :foreground ,orange-muted :extend t :slant italic :inherit fixed-pitch))))
   `(org-code ((t (:background ,dark :foreground ,baby-blue :inherit fixed-pitch))))
   `(org-verbatim ((t (:background ,dark :foreground ,primary-red :inherit fixed-pitch))))
   `(org-meta-line ((t (:foreground ,light-grey :slant italic))))

   ;; Org mode with hidden asterisks
   `(org-level-1 ((t (:foreground ,primary-red :weight bold :height 1.2))))
   `(org-level-2 ((t (:foreground ,gold :weight bold :height 1.1))))
   `(org-level-3 ((t (:foreground ,baby-blue :weight bold))))
   `(org-level-4 ((t (:foreground ,primary-red :weight bold))))
   `(org-level-5 ((t (:foreground ,gold :weight bold))))
   `(org-level-6 ((t (:foreground ,baby-blue :weight bold))))
   `(org-level-7 ((t (:foreground ,primary-red :weight bold))))
   `(org-level-8 ((t (:foreground ,gold :weight bold))))
   `(org-document-title ((t (:foreground ,primary-red :weight bold :height 1.3))))
   `(org-document-info ((t (:foreground ,light-grey))))
   `(org-todo ((t (:foreground ,lsp-todo :weight bold))))
   `(org-done ((t (:foreground ,green :weight bold))))
   `(org-headline-done ((t (:foreground ,light-grey))))
   `(org-hide ((t (:foreground ,black)))) ;; Hide leading asterisks
   `(org-ellipsis ((t (:foreground ,light-grey :underline nil)))) ;; Style for folded content indicator
   `(org-table ((t (:foreground ,regular :inherit fixed-pitch))))
   `(org-formula ((t (:foreground ,baby-blue :inherit fixed-pitch))))
   `(org-checkbox ((t (:foreground ,primary-red :weight bold :inherit fixed-pitch))))
   `(org-date ((t (:foreground ,gold :underline t))))
   `(org-special-keyword ((t (:foreground ,light-grey :slant italic))))
   `(org-tag ((t (:foreground ,light-grey :weight normal))))

   ;; Magit
   `(magit-section-highlight ((t (:background ,charcoal))))
   `(magit-diff-hunk-heading ((t (:background ,dark :foreground ,light-grey))))
   `(magit-diff-hunk-heading-highlight ((t (:background ,charcoal :foreground ,regular))))
   `(magit-diff-context ((t (:foreground ,light-grey))))
   `(magit-diff-context-highlight ((t (:background ,dark :foreground ,regular))))
   `(magit-diff-added ((t (:background ,charcoal :foreground ,green))))
   `(magit-diff-added-highlight ((t (:background ,charcoal :foreground ,green :weight bold))))
   `(magit-diff-removed ((t (:background ,deep-red :foreground ,pale-red))))
   `(magit-diff-removed-highlight ((t (:background ,dark-red :foreground ,pale-red :weight bold))))
   `(magit-hash ((t (:foreground ,light-grey))))
   `(magit-branch-local ((t (:foreground ,baby-blue :weight bold))))
   `(magit-branch-remote ((t (:foreground ,primary-red :weight bold))))

   ;; Company
   `(company-tooltip ((t (:background ,dark :foreground ,regular))))
   `(company-tooltip-selection ((t (:background ,selection-bg :foreground ,selection-fg))))
   `(company-tooltip-common ((t (:foreground ,primary-red))))
   `(company-tooltip-common-selection ((t (:foreground ,light-red :weight bold))))
   `(company-tooltip-annotation ((t (:foreground ,light-grey))))
   `(company-scrollbar-fg ((t (:background ,primary-red))))
   `(company-scrollbar-bg ((t (:background ,charcoal))))
   `(company-preview ((t (:foreground ,light-grey :slant italic))))
   `(company-preview-common ((t (:foreground ,light-red :slant italic))))

   ;; Ido
   `(ido-first-match ((t (:foreground ,primary-red :weight bold))))
   `(ido-only-match ((t (:foreground ,gold :weight bold))))
   `(ido-subdir ((t (:foreground ,primary-red))))
   `(ido-indicator ((t (:foreground ,lsp-error))))
   `(ido-virtual ((t (:foreground ,light-grey))))

   ;; Helm
   `(helm-selection ((t (:background ,selection-bg :foreground ,selection-fg))))
   `(helm-match ((t (:foreground ,primary-red :weight bold))))
   `(helm-source-header ((t (:background ,charcoal :foreground ,primary-red :weight bold :height 1.1))))
   `(helm-candidate-number ((t (:foreground ,baby-blue :weight bold))))
   `(helm-ff-directory ((t (:foreground ,primary-red :weight bold))))
   `(helm-ff-file ((t (:foreground ,regular))))
   `(helm-ff-executable ((t (:foreground ,green))))

   ;; Corfu
   `(corfu-default ((t (:background ,dark :foreground ,regular))))
   `(corfu-current ((t (:background ,selection-bg :foreground ,selection-fg :weight bold))))

   ;; Which-key
   `(which-key-key-face ((t (:foreground ,primary-red :weight bold))))
   `(which-key-separator-face ((t (:foreground ,mid-grey))))
   `(which-key-command-description-face ((t (:foreground ,regular))))
   `(which-key-group-description-face ((t (:foreground ,gold))))
   `(which-key-special-key-face ((t (:foreground ,baby-blue :weight bold))))

   ;; Line numbers
   `(line-number ((t (:foreground ,light-grey :inherit fixed-pitch))))
   `(line-number-current-line ((t (:foreground ,gold-bright :weight bold :inherit fixed-pitch))))

   ;; Parenthesis matching
   `(sp-show-pair-match-face ((t (:background ,highlight-bg :foreground ,regular :weight bold))))
   `(sp-show-pair-mismatch-face ((t (:background ,scarlet :foreground ,regular :weight bold))))

   ;; Rainbow delimiters
   `(rainbow-delimiters-depth-1-face ((t (:foreground ,primary-red))))
   `(rainbow-delimiters-depth-2-face ((t (:foreground ,gold))))
   `(rainbow-delimiters-depth-3-face ((t (:foreground ,baby-blue))))
   `(rainbow-delimiters-depth-4-face ((t (:foreground ,purple-dark))))
   `(rainbow-delimiters-depth-5-face ((t (:foreground ,green))))
   `(rainbow-delimiters-depth-6-face ((t (:foreground ,aquamarine))))
   `(rainbow-delimiters-depth-7-face ((t (:foreground ,orange-muted))))
   `(rainbow-delimiters-depth-8-face ((t (:foreground ,light-red))))
   `(rainbow-delimiters-depth-9-face ((t (:foreground ,light-grey))))
   `(rainbow-delimiters-mismatched-face ((t (:foreground ,lsp-error :weight bold))))
   `(rainbow-delimiters-unmatched-face ((t (:foreground ,lsp-error :weight bold))))

   ;; Dired
   `(dired-directory ((t (:foreground ,primary-red :weight bold))))
   `(dired-ignored ((t (:foreground ,light-grey))))
   `(dired-flagged ((t (:foreground ,lsp-error))))
   `(dired-marked ((t (:foreground ,gold :weight bold))))
   `(dired-symlink ((t (:foreground ,gold :slant italic))))
   `(dired-header ((t (:foreground ,primary-red :weight bold :height 1.1))))

   ;; Diredfl - text faces are transparent (no background)
   `(diredfl-autofile-name ((t (:foreground ,purple-dark :background unspecified))))
   `(diredfl-compressed-file-name ((t (:foreground ,purple-dark :background unspecified))))
   `(diredfl-compressed-file-suffix ((t (:foreground ,orange-muted :background unspecified))))
   `(diredfl-date-time ((t (:foreground ,light-grey :background unspecified))))
   `(diredfl-deletion ((t (:foreground ,lsp-error :weight bold :background unspecified))))
   `(diredfl-deletion-file-name ((t (:foreground ,lsp-error :background unspecified))))
   `(diredfl-dir-heading ((t (:foreground ,primary-red :weight bold :background unspecified))))
   `(diredfl-dir-name ((t (:foreground ,primary-red :weight bold :background unspecified))))
   `(diredfl-dir-priv ((t (:foreground ,primary-red :background unspecified))))
   `(diredfl-exec-priv ((t (:foreground ,green :background unspecified))))
   `(diredfl-executable-tag ((t (:foreground ,green :weight bold :background unspecified))))
   `(diredfl-file-name ((t (:foreground ,regular :background unspecified))))
   `(diredfl-file-suffix ((t (:foreground ,light-grey :background unspecified))))
   `(diredfl-flag-mark ((t (:foreground ,gold :weight bold :background unspecified))))
   `(diredfl-flag-mark-line ((t (:background ,charcoal))))
   `(diredfl-ignored-file-name ((t (:foreground ,light-grey :background unspecified))))
   `(diredfl-link-priv ((t (:foreground ,gold :background unspecified))))
   `(diredfl-no-priv ((t (:foreground ,light-grey :background unspecified))))
   `(diredfl-number ((t (:foreground ,baby-blue :background unspecified))))
   `(diredfl-other-priv ((t (:foreground ,purple-dark :background unspecified))))
   `(diredfl-rare-priv ((t (:foreground ,purple-bright :background unspecified))))
   `(diredfl-read-priv ((t (:foreground ,baby-blue :background unspecified))))
   `(diredfl-symlink ((t (:foreground ,gold :slant italic :background unspecified))))
   `(diredfl-tagged-autofile-name ((t (:foreground ,purple-dark :background unspecified))))
   `(diredfl-write-priv ((t (:foreground ,orange-muted :background unspecified))))

   ;; Terminal colors
   `(term-color-black ((t (:foreground ,term0 :background ,term0))))
   `(term-color-red ((t (:foreground ,term1 :background ,term1))))
   `(term-color-green ((t (:foreground ,term2 :background ,term2))))
   `(term-color-yellow ((t (:foreground ,term3 :background ,term3))))
   `(term-color-blue ((t (:foreground ,term4 :background ,term4))))
   `(term-color-magenta ((t (:foreground ,term5 :background ,term5))))
   `(term-color-cyan ((t (:foreground ,term6 :background ,term6))))
   `(term-color-white ((t (:foreground ,term7 :background ,term7))))

   ;; ANSI terminal colors
   `(ansi-color-black ((t (:foreground ,term0 :background ,term0))))
   `(ansi-color-red ((t (:foreground ,term1 :background ,term1))))
   `(ansi-color-green ((t (:foreground ,term2 :background ,term2))))
   `(ansi-color-yellow ((t (:foreground ,term3 :background ,term3))))
   `(ansi-color-blue ((t (:foreground ,term4 :background ,term4))))
   `(ansi-color-magenta ((t (:foreground ,term5 :background ,term5))))
   `(ansi-color-cyan ((t (:foreground ,term6 :background ,term6))))
   `(ansi-color-white ((t (:foreground ,term7 :background ,term7))))
   `(ansi-color-bright-black ((t (:foreground ,term8 :background ,term8))))
   `(ansi-color-bright-red ((t (:foreground ,term9 :background ,term9))))
   `(ansi-color-bright-green ((t (:foreground ,term10 :background ,term10))))
   `(ansi-color-bright-yellow ((t (:foreground ,term11 :background ,term11))))
   `(ansi-color-bright-blue ((t (:foreground ,term12 :background ,term12))))
   `(ansi-color-bright-magenta ((t (:foreground ,term13 :background ,term13))))
   `(ansi-color-bright-cyan ((t (:foreground ,term14 :background ,term14))))
   `(ansi-color-bright-white ((t (:foreground ,term15 :background ,term15))))

   ;; EShell
   `(eshell-prompt ((t (:foreground ,primary-red :weight bold))))
   `(eshell-ls-directory ((t (:foreground ,primary-red :weight bold))))
   `(eshell-ls-symlink ((t (:foreground ,gold :slant italic))))
   `(eshell-ls-executable ((t (:foreground ,green))))
   `(eshell-ls-archive ((t (:foreground ,purple-dark))))
   `(eshell-ls-backup ((t (:foreground ,light-grey))))
   `(eshell-ls-clutter ((t (:foreground ,lsp-error))))
   `(eshell-ls-missing ((t (:foreground ,lsp-error))))
   `(eshell-ls-product ((t (:foreground ,light-grey))))
   `(eshell-ls-readonly ((t (:foreground ,light-grey))))
   `(eshell-ls-special ((t (:foreground ,gold))))
   `(eshell-ls-unreadable ((t (:foreground ,light-grey))))

   ;; Improved markdown mode
   `(markdown-header-face ((t (:foreground ,primary-red :weight bold))))
   `(markdown-header-face-1 ((t (:foreground ,primary-red :weight bold :height 1.2))))
   `(markdown-header-face-2 ((t (:foreground ,light-red :weight bold :height 1.1))))
   `(markdown-header-face-3 ((t (:foreground ,gold :weight bold))))
   `(markdown-header-face-4 ((t (:foreground ,orange-muted :weight bold))))
   `(markdown-inline-code-face ((t (:foreground ,baby-blue :background ,dark :inherit fixed-pitch))))
   `(markdown-code-face ((t (:background ,dark :extend t :inherit fixed-pitch))))
   `(markdown-pre-face ((t (:background ,dark :inherit fixed-pitch))))
   `(markdown-table-face ((t (:foreground ,regular :inherit fixed-pitch))))

   ;; Web mode
   `(web-mode-html-tag-face ((t (:foreground ,primary-red))))
   `(web-mode-html-tag-bracket-face ((t (:foreground ,light-grey))))
   `(web-mode-html-attr-name-face ((t (:foreground ,attributes))))
   `(web-mode-html-attr-value-face ((t (:foreground ,strings))))
   `(web-mode-css-selector-face ((t (:foreground ,primary-red))))
   `(web-mode-css-property-name-face ((t (:foreground ,attributes))))
   `(web-mode-css-string-face ((t (:foreground ,strings))))

   ;; Flycheck
   `(flycheck-error ((t (:underline (:style wave :color ,lsp-error)))))
   `(flycheck-warning ((t (:underline (:style wave :color ,lsp-warning)))))
   `(flycheck-info ((t (:underline (:style wave :color ,lsp-info)))))
   `(flycheck-fringe-error ((t (:foreground ,lsp-error))))
   `(flycheck-fringe-warning ((t (:foreground ,lsp-warning))))
   `(flycheck-fringe-info ((t (:foreground ,lsp-info))))

   ;; Flymake
   `(flymake-error ((t (:inherit error :underline (:style wave :color ,lsp-error)))))
   `(flymake-warning ((t (:inherit warning :underline (:style wave :color ,lsp-warning)))))
   `(flymake-note ((t (:foreground ,lsp-hint :underline (:style wave :color ,lsp-hint)))))
   `(flymake-error-echo ((t (:foreground ,lsp-error))))
   `(flymake-warning-echo ((t (:foreground ,lsp-warning))))
   `(flymake-note-echo ((t (:foreground ,lsp-hint))))

   ;; Mini-buffer customization
   `(minibuffer-prompt ((t (:foreground ,primary-red :weight bold))))

   ;; LSP document highlights
   `(lsp-face-highlight-textual ((t (:background ,highlight-bg :foreground ,regular :weight bold))))
   `(lsp-face-highlight-read ((t (:background ,baby-blue :foreground ,black :weight bold))))
   `(lsp-face-highlight-write ((t (:background ,dark-red :foreground ,pale-red :weight bold))))

   ;; Eglot
   `(eglot-highlight-symbol-face ((t (:background ,highlight-bg :foreground ,regular :weight bold))))
   `(eglot-mode-line ((t (:foreground ,primary-red :weight bold))))
   `(eglot-code-action-indicator-face ((t (:foreground ,primary-red :weight bold))))
   `(eglot-diagnostic-tag-unnecessary-face ((t (:foreground ,light-grey :slant italic))))
   `(eglot-diagnostic-tag-deprecated-face ((t (:foreground ,light-grey :strike-through t))))
   `(eglot-inlay-hint-face ((t (:foreground ,light-grey :height 0.8 :slant italic))))
   `(eglot-type-hint-face ((t (:foreground ,light-grey :height 0.8 :slant italic))))
   `(eglot-parameter-hint-face ((t (:foreground ,light-grey :height 0.8 :slant italic))))

   ;; Eglot semantic token types (follow Red Ash syntax)
   `(eglot-semantic-namespace ((t (:foreground ,primary-red :weight bold))))
   `(eglot-semantic-type ((t (:foreground ,types))))
   `(eglot-semantic-class ((t (:foreground ,types))))
   `(eglot-semantic-enum ((t (:foreground ,types))))
   `(eglot-semantic-interface ((t (:foreground ,types))))
   `(eglot-semantic-struct ((t (:foreground ,types))))
   `(eglot-semantic-typeParameter ((t (:foreground ,types))))
   `(eglot-semantic-decorator ((t (:foreground ,types))))
   `(eglot-semantic-parameter ((t (:foreground ,variables))))
   `(eglot-semantic-variable ((t (:foreground ,variables))))
   `(eglot-semantic-property ((t (:foreground ,attributes))))
   `(eglot-semantic-enumMember ((t (:foreground ,constants :weight bold))))
   `(eglot-semantic-event ((t (:foreground ,variables))))
   `(eglot-semantic-function ((t (:foreground ,functions :weight bold))))
   `(eglot-semantic-method ((t (:foreground ,functions :weight bold))))
   `(eglot-semantic-macro ((t (:foreground ,orange-strong))))
   `(eglot-semantic-keyword ((t (:foreground ,primary-red :weight bold))))
   `(eglot-semantic-modifier ((t (:foreground ,primary-red :weight bold))))
   `(eglot-semantic-comment ((t (:foreground ,comments :slant italic))))
   `(eglot-semantic-string ((t (:foreground ,strings))))
   `(eglot-semantic-regexp ((t (:foreground ,strings))))
   `(eglot-semantic-number ((t (:foreground ,numbers))))
   `(eglot-semantic-operator ((t (:foreground ,regular))))

   ;; Eglot semantic token modifiers
   `(eglot-semantic-declaration ((t (:foreground unspecified :weight bold))))
   `(eglot-semantic-definition ((t (:foreground unspecified :weight bold))))
   `(eglot-semantic-readonly ((t (:foreground ,constants))))
   `(eglot-semantic-static ((t (:foreground ,constants))))
   `(eglot-semantic-deprecated ((t (:foreground ,light-grey :strike-through t))))
   `(eglot-semantic-abstract ((t (:foreground ,primary-red))))
   `(eglot-semantic-async ((t (:foreground ,gold))))
   `(eglot-semantic-modification ((t (:foreground ,light-red :weight bold))))
   `(eglot-semantic-documentation ((t (:foreground ,comments :slant italic))))
   `(eglot-semantic-defaultLibrary ((t (:foreground ,builtins :weight bold))))

   ;; Info and help modes
   `(info-title-1 ((t (:foreground ,primary-red :weight bold :height 1.3))))
   `(info-title-2 ((t (:foreground ,light-red :weight bold :height 1.2))))
   `(info-title-3 ((t (:foreground ,gold :weight bold :height 1.1))))
   `(info-title-4 ((t (:foreground ,orange-muted :weight bold))))
   `(Info-quoted ((t (:foreground ,baby-blue))))
   `(info-menu-header ((t (:foreground ,primary-red :weight bold))))
   `(info-menu-star ((t (:foreground ,primary-red))))
   `(info-node ((t (:foreground ,primary-red :weight bold))))
   `(info-xref ((t (:foreground ,primary-red :underline t))))
   `(info-xref-visited ((t (:foreground ,purple-dark :underline t))))

   ;; Tabs - flat, boxless styling like doom-acario-dark:
   ;; the current tab shares the buffer background and inactive tabs blend into
   ;; the tab strip, without outlines or alternating backgrounds.
   `(tab-line ((t (:background ,dark :foreground ,light-grey :box nil))))
   `(tab-line-tab ((t (:background ,black :foreground ,regular :box nil))))
   `(tab-line-tab-current ((t (:background ,black :foreground ,regular :box nil))))
   `(tab-line-tab-inactive ((t (:background ,dark :foreground ,light-grey :box nil))))
   `(tab-line-tab-inactive-alternate ((t (:background ,dark :foreground ,light-grey :box nil))))
   `(tab-line-tab-modified ((t (:background ,black :foreground ,gold :slant normal :box nil))))
   `(tab-line-tab-special ((t (:background ,black :foreground ,primary-red :weight bold :box nil))))
   `(tab-line-tab-group ((t (:background ,dark :foreground ,light-grey :box nil))))
   `(tab-line-active ((t (:background ,black :foreground ,regular :box nil))))
   `(tab-line-inactive ((t (:background ,dark :foreground ,light-grey :box nil))))
   `(tab-line-highlight ((t (:background ,black :foreground ,light-red :box nil))))
   `(tab-line-close-highlight ((t (:foreground ,primary-red :box nil))))

   `(tab-bar ((t (:background ,dark :foreground ,light-grey :box nil))))
   `(tab-bar-tab ((t (:background ,black :foreground ,regular :box nil))))
   `(tab-bar-tab-inactive ((t (:background ,dark :foreground ,light-grey :box nil))))
   `(tab-bar-tab-highlight ((t (:background ,black :foreground ,light-red :box nil))))
   `(tab-bar-tab-group-current ((t (:background ,black :foreground ,regular :weight bold :box nil))))
   `(tab-bar-tab-group-inactive ((t (:background ,dark :foreground ,light-grey :box nil))))
   `(tab-bar-tab-ungrouped ((t (:background ,dark :foreground ,light-grey :box nil))))

   `(centaur-tabs-default ((t (:background ,dark :foreground ,light-grey :box nil))))
   `(centaur-tabs-selected ((t (:background ,black :foreground ,regular :box nil))))
   `(centaur-tabs-unselected ((t (:background ,dark :foreground ,light-grey :box nil))))
   `(centaur-tabs-selected-modified ((t (:background ,black :foreground ,gold :box nil))))
   `(centaur-tabs-unselected-modified ((t (:background ,dark :foreground ,gold :box nil))))
   `(centaur-tabs-active-bar-face ((t (:background ,primary-red))))
   `(centaur-tabs-modified-marker-selected ((t (:foreground ,gold :inherit centaur-tabs-selected))))
   `(centaur-tabs-modified-marker-unselected ((t (:foreground ,gold :inherit centaur-tabs-unselected))))
   `(centaur-tabs-close-selected ((t (:inherit centaur-tabs-selected))))
   `(centaur-tabs-close-unselected ((t (:inherit centaur-tabs-unselected))))

   ;; message
   `(message-header-to ((t (:foreground ,primary-red))))
   `(message-header-cc ((t (:foreground ,gold))))
   `(message-header-subject ((t (:foreground ,regular :weight bold))))
   `(message-header-newsgroups ((t (:foreground ,light-grey))))
   `(message-header-other ((t (:foreground ,terminal-foreground))))
   `(message-header-name ((t (:foreground ,primary-red))))
   `(message-header-xheader ((t (:foreground ,light-grey))))
   `(message-separator ((t (:foreground ,light-grey))))
   `(message-cited-text-1 ((t (:foreground ,light-grey))))
   `(message-cited-text-2 ((t (:foreground ,yellow-muted))))
   `(message-cited-text-3 ((t (:foreground ,orange-muted))))
   `(message-cited-text-4 ((t (:foreground ,baby-blue))))
   `(message-mml ((t (:foreground ,gold))))
   `(message-signature-separator ((t (:foreground ,light-grey))))

   ;; Fixed-pitch faces
   `(fixed-pitch ((t (:family "monospace"))))
   `(fixed-pitch-serif ((t (:family "monospace serif"))))

   ;; Variable-pitch face
   `(variable-pitch ((t (:family "sans serif"))))
   ))

;; Add org-mode hooks for hiding leading stars
(with-eval-after-load 'org
  (setq org-hide-leading-stars t)
  (setq org-startup-indented t))

;;;###autoload
(when load-file-name
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'red-ash)
;;; red-ash-theme.el ends here
