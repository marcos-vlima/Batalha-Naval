@echo off
setlocal enabledelayedexpansion

title Batalha Naval

for /l %%i in (0,1,24) do (
    set "casa%%i= "
    set "navio%%i="
)

set /a linha=0
set /a coluna=0
set /a navios=3
set /a tiros=15
set /a acertos=0

set "mensagem="
set "resultado="

call :PosicionarNavios

:: ===========================================
:: Iniciar o jogo
:InicioJogo

if defined resultado (
    goto FimDeJogo
)

call :DesenharTabuleiro

echo   Acertos: %acertos%/%navios%    Tiros restantes: %tiros%
echo.  %mensagem%
echo   W A S D movem, 1 atira, Q sai

choice /c wasd1q /n >nul
set /a tecla=%errorlevel%

if %tecla%==1 goto MoverCima
if %tecla%==2 goto MoverEsquerda
if %tecla%==3 goto MoverBaixo
if %tecla%==4 goto MoverDireita
if %tecla%==5 goto Atirar
if %tecla%==6 exit /b

goto InicioJogo

:: ===========================================
:: Mover o cursor
:MoverCima
set /a linha-=1
if %linha% lss 0 set /a linha=4
goto InicioJogo

:MoverBaixo
set /a linha+=1
if %linha% gtr 4 set /a linha=0
goto InicioJogo

:MoverEsquerda
set /a coluna-=1
if %coluna% lss 0 set /a coluna=4
goto InicioJogo

:MoverDireita
set /a coluna+=1
if %coluna% gtr 4 set /a coluna=0
goto InicioJogo

:: ===========================================
:: Atirar na casa
:Atirar

set /a posicao=linha*5+coluna

if not "!casa%posicao%!"==" " (
    set "mensagem=Voce ja atirou nesta casa."
    goto InicioJogo
)

set /a tiros-=1

if defined navio%posicao% (
    set "casa%posicao%=[31mX[0m"
    set /a acertos+=1
    set "mensagem=Acertou um navio."
) else (
    set "casa%posicao%=[36mO[0m"
    set "mensagem=Agua."
)

call :VerificarVencedor
goto InicioJogo

:: ===========================================
:: Verificar vencedor
:VerificarVencedor

if %acertos% equ %navios% (
    set "resultado=[32mVoce venceu.[0m"
    exit /b
)

if %tiros% equ 0 (
    set "resultado=[31mVoce perdeu.[0m"
)
exit /b

:: ===========================================
:: Sortear os navios
:PosicionarNavios
set /a sorteados=0

:SortearNavio
set /a posicao=%random% %% 25

if defined navio%posicao% goto SortearNavio

set "navio%posicao%=1"
set /a sorteados+=1

if %sorteados% lss %navios% goto SortearNavio
exit /b

:: ===========================================
:: Revelar todas as casas
:RevelarCasas

for /l %%i in (0,1,24) do (
    if "!casa%%i!"==" " (
        if defined navio%%i (
            set "casa%%i=[32mN[0m"
        ) else (
            set "casa%%i=[36mO[0m"
        )
    )
)
exit /b

:: ===========================================
:: Fim de jogo
:FimDeJogo
call :RevelarCasas
call :DesenharTabuleiro

echo   Fim de jogo.
echo   %resultado%
echo.
pause
exit /b

:: ===========================================
:: Desenho do tabuleiro
:DesenharTabuleiro

cls
set /a posicao=linha*5+coluna

for /l %%i in (0,1,24) do (
    if %%i==%posicao% (
        set "tela%%i=[!casa%%i!]"
    ) else (
        set "tela%%i= !casa%%i! "
    )
)

echo.
echo   BATALHA NAVAL
echo.

echo    %tela0% ^| %tela1% ^| %tela2% ^| %tela3% ^| %tela4%
echo   -----+-----+-----+-----+-----
echo    %tela5% ^| %tela6% ^| %tela7% ^| %tela8% ^| %tela9%
echo   -----+-----+-----+-----+-----
echo    %tela10% ^| %tela11% ^| %tela12% ^| %tela13% ^| %tela14%
echo   -----+-----+-----+-----+-----
echo    %tela15% ^| %tela16% ^| %tela17% ^| %tela18% ^| %tela19%
echo   -----+-----+-----+-----+-----
echo    %tela20% ^| %tela21% ^| %tela22% ^| %tela23% ^| %tela24%
echo.
exit /b