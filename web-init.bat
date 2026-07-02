 @echo off
echo digite o nome do seu projeto web:
set /p pasta=
if exist "%pasta%" (
    echo Essa pasta ja existe!  
    choice /c YN /m "Deseja tentar novamente?"
    if errorlevel 2 goto leave
    web-init
) else (
    echo nome do seu projeto web sera: %pasta%!
    md "%pasta%"
    mkdir "%pasta%\js"
    mkdir "%pasta%\css"
    choice /c YN /m "Deseja criar uma pasta para imagens?"
    if errorlevel 2 goto skip_images
    mkdir "%pasta%\images"
    :skip_images
    choice /c YN /m "Deseja criar uma pasta para audio?"
    if errorlevel 2 goto skip_audio
    mkdir "%pasta%\audio"
    :skip_audio
    cd "%pasta%"
    (
    echo ^<!DOCTYPE html^>
    echo ^<html lang="en"^>
    echo ^<head^>
    echo     ^<meta charset="UTF-8"^>
    echo     ^<meta name="viewport" content="width=device-width, initial-scale=1.0"^>
    echo     ^<title^>%pasta%^</title^>
    echo     ^<link rel="stylesheet" href="css/styles.css"^>
    echo ^</head^>
    echo ^<body^>
    echo     ^<script src="js/app.js"^>^</script^>
    echo ^</body^>
    echo ^</html^>
    ) > index.html
    type nul > js/app.js
    type nul > css/styles.css
    git init
    echo abrindo vscode, aguarde...
    code .
    :leave
    pause
    exit
)