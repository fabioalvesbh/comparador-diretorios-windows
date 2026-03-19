@echo off
setlocal

echo ============================
echo COMPARADOR DE DIRETORIOS
echo ============================

set /p origem=Digite o caminho de ORIGEM:
set /p destino=Digite o caminho de DESTINO:

echo.
echo ============================
echo LIMPANDO CONEXOES
echo ============================
net use * /delete /y

echo.
echo ============================
echo AUTENTICANDO
echo ============================
net use %origem%
net use %destino%

echo.
echo ============================
echo TESTANDO ACESSO
echo ============================
dir %origem%
dir %destino%

pause

set log=resultado.txt

echo.
echo ============================
echo COMPARANDO
echo ============================

robocopy "%origem%" "%destino%" ^
/E /L /BYTES /R:1 /W:1 /NJH /NJS /LOG:%log%

echo.
echo ============================
echo RESULTADO
echo ============================

findstr /C:"Extras" %log%
findstr /C:"Mismatch" %log%
findstr /C:"Failed" %log%

echo.
echo Se tudo estiver ZERO, esta IDENTICO

pause
endlocal