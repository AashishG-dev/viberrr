!macro NSIS_HOOK_PREINSTALL
  DetailPrint "Preparing Viberrr Music Studio & Offline Audio Engine..."
!macroend

!macro NSIS_HOOK_POSTINSTALL
  DetailPrint "Viberrr - By Aashish installed successfully."
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  MessageBox MB_OK|MB_ICONINFORMATION "You are about to uninstall Viberrr - By Aashish.$\r$\n$\r$\nTip: If you want to keep your playlists or liked tracks, export a JSON backup from Library -> Backup first."
!macroend

!macro NSIS_HOOK_POSTUNINSTALL
  MessageBox MB_OK|MB_ICONINFORMATION "Viberrr has been uninstalled from your PC.$\r$\n$\r$\nThank you for listening with Viberrr - By Aashish!"
!macroend
