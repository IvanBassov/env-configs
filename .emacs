; Suppress the startup splash screen.
(setq inhibit-startup-screen t)

; Keep a scroll bar visible on the right edge.
(customize-set-variable 'scroll-bar-mode 'right)

; Enable the horizontal scroll bar.
(customize-set-variable 'horizontal-scroll-bar-mode t)

; Set the default font height to 120 (12pt at default scale).
(set-face-attribute 'default nil :height 120)

; Highlight matching parentheses in real time.
(show-paren-mode 1)

; Disable electric indent to keep manual indentation control.
(electric-indent-mode -1)

; Enable CUA keybindings for copy, cut, and paste.
(cua-mode t)

; Activate visual selection highlighting.
(transient-mark-mode 1)

; Replace selections when typing.
(delete-selection-mode 1)

; Keep the CUA selection active after copying text.
;(setq cua-keep-region-after-copy t)

; Insert spaces instead of tabs by default.
(setq-default indent-tabs-mode nil)

; Preserve the desktop (buffers, windows, history) on exit.
(desktop-save-mode 1)

; Restore frame configurations when the desktop loads.
(setq desktop-restore-frames t)

; Auto-save the desktop every 300 seconds.
(setq desktop-auto-save-timeout 300)

; Display the current column number in the mode line.
(setq column-number-mode t)

; Highlight trailing whitespace in buffers.
(setq-default show-trailing-whitespace t)

; Tint selected regions with a soft background color.
(set-face-attribute 'region nil :background "#f0dc84")

; Show line numbers in every buffer.
;(global-display-line-numbers-mode)

; Skip creation of backup~ files beside originals.
(setq make-backup-files nil)

; Skip automatic #autosave# lock files.
(setq auto-save-default nil)

(custom-set-variables
 ;; Managed by Custom; edit here with care.
 ;; Your init file should contain only this single block.
 ;; Duplicate or malformed entries can break saved settings.
 '(safe-local-variable-values
   (quote
    ((whitespace-style face empty tabs lines-tail trailing)
     (whitespace-line-column . 100)
     (whitespace-mode t)))))
(custom-set-faces
 ;; Managed by Custom; keep only one such block in this file.
 ;; Manual edits may disrupt how faces are saved.
 )
