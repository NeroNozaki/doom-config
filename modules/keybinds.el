;;; keybinds.el -*- lexical-binding: t; -*-

;;; Code:
(after! evil
  (setq evil-move-cursor-back nil
        evil-want-fine-undo t))

(map! :leader :desc "close window" :nv "0" #'+workspace/close-window-or-workspace)
(map! :leader :desc "close all windows but this one" :nv "1" #'delete-other-windows)
(map! :leader :desc "split window below" :nv "2" #'split-window-below)
(map! :leader :desc "split window right" :nv "3" #'split-window-right)


(map! :leader :desc "eval-buffer" :nv "e b" #'eval-buffer)
(map! :leader :desc "buffer write" :nv "b w" #'save-buffer)

(map! :leader :desc "execute extended command" :nv "SPC" #'execute-extended-command)
(map! :leader :desc "kill buffer" :nv "k" #'kill-current-buffer)
(map! :mode dired-mode :nv "DEL" #'dired-unmark-backward)
(map! :leader :desc "toggle inline hints" :nv "c h" #'toggle-inline-hints)
(after! dired (map! :mode dired-mode :nv "+" #'dired-create-path))
(map! :nv "-" #'dired-jump)
(map! "C->" #'doom/increase-font-size)
(map! "C-<" #'doom/decrease-font-size)
(after! vertico
  (map! :map vertico-map
        "DEL" #'backward-delete-char)
  (map! :map vertico-map
        "C-<backspace>" #'vertico-directory-delete-word))
(map! :leader :desc "ripgrep on current project" :nv "s g" #'consult-ripgrep)
(move-text-default-bindings)

(provide 'keybinds)
;;; keybinds.el ends here
