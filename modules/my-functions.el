;;; my-functions.el -*- lexical-binding: t; -*-

(defun my/write-to-file ()
  "Write contents of buffer to another file"
  (interactive)
  (write-region (point-min) (point-max) (read-file-name "Save buffer contents to: ")))

(defvar my/eglot-inlay-hints-enabled t
  "Whether Eglot should display inlay hints in its managed buffers.")

(defun my/eglot--apply-inlay-hints-setting ()
  "Apply `my/eglot-inlay-hints-enabled' in the current buffer."
  (when (bound-and-true-p eglot--managed-mode)
    (eglot-inlay-hints-mode (if my/eglot-inlay-hints-enabled 1 -1))
    (when (and my/eglot-inlay-hints-enabled
               (bound-and-true-p eglot-inlay-hints-mode)
               (fboundp 'eglot--update-hints-1))
      (when-let* ((window (get-buffer-window (current-buffer))))
        (eglot--update-hints-1 (window-start window) (window-end window))))))

(defun my/eglot--keep-inlay-hints-off-h ()
  "Turn inlay hints back off in buffers Eglot has just re-activated."
  (unless my/eglot-inlay-hints-enabled
    (eglot-inlay-hints-mode -1)))

(defun toggle-inline-hints ()
  "Toggle Eglot inlay hints in all Eglot buffers, persistently.

Unlike calling `eglot-inlay-hints-mode' directly, this also remembers the
choice, so hints stay off when a buffer is reverted, reopened, or reconnected."
  (interactive)
  (setq my/eglot-inlay-hints-enabled (not my/eglot-inlay-hints-enabled))
  (dolist (buffer (buffer-list))
    (with-current-buffer buffer
      (my/eglot--apply-inlay-hints-setting)))
  (message "Eglot inlay hints %s"
           (if my/eglot-inlay-hints-enabled "enabled" "disabled")))

(after! eglot
  (add-hook 'eglot-managed-mode-hook #'my/eglot--keep-inlay-hints-off-h))

(defun dired-create-path (path)
  "Create PATH as a file or directory, depending on its trailing slash."
  (interactive
   (list (read-string "Create path: ")))
  (let ((path (expand-file-name path default-directory)))
    (if (string-suffix-p "/" path)
        (make-directory path t)
      (make-directory (file-name-directory path) t)
      (write-region "" nil path nil 'silent))
    (revert-buffer)))

(provide 'my-functions)
