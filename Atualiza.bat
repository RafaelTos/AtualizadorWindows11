@echo off
:: ATUALIZAÇÃO SILENCIOSA PARA WINDOWS 11 (Mantendo arquivos e apps)
:: O /WAIT garante que o script pause até que a primeira fase termine.
START /WAIT "Atualizando Win11" "C:\Users\rerbe\Downloads\Iso\setup.exe" /Auto Upgrade /quiet /DynamicUpdate Disable /NoReboot

:: Opcional: Cria um log para você saber que a primeira fase terminou.
ECHO W11_Upgrade_Fase1_Concluida em %DATE% %TIME% > "C:\Users\rerbe\Downloads\Iso\install_log.txt" 

:: ***************************************************************
:: ADIÇÃO: PRÓXIMOS PASSOS PÓS-PRIMEIRA FASE
:: ***************************************************************

ECHO.
ECHO =========================================================
ECHO PRIMEIRA FASE DA INSTALAÇÃO DO WINDOWS 11 CONCLUÍDA.
ECHO O PC PRECISA REINICIAR PARA CONTINUAR A ATUALIZAÇÃO.
ECHO =========================================================
ECHO.

:: Comando para REINICIAR (Você pode descomentar uma das opções abaixo)

:: OPÇÃO 1: Reinicia em 60 segundos (tempo para o usuário cancelar ou ver a mensagem)
ECHO O PC irá reiniciar em 60 segundos. Pressione CTRL+C para cancelar.
shutdown /r /t 60 

:: OPÇÃO 2: Reinicia IMEDIATAMENTE (Descomente se preferir)
:: shutdown /r /t 0