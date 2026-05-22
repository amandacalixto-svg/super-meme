# Passo a Passo - Exportar Jogo como Aplicativo

## 0) Passo obrigatorio antes de tudo (SDKs corretos)

1. Abra o guia oficial de SDKs da sua versao do GameMaker.
2. Use somente as versoes de SDK/NDK/JDK/Visual Studio pedidas para aquela versao.
3. Se voce estiver em versoes recentes (2024.13+), siga os links da Wiki oficial da GameMaker no GitHub.

## A) Windows (.exe / .zip)

1. Instale o Visual Studio 2022 com `Desktop development with C++`.
2. No GameMaker, abra `File > Preferences > Platform Settings > Windows`.
3. Configure o caminho do VS2022 para `VsDevCmd.bat`.
4. Em `Game Options > Windows`, configure:
- Nome do jogo
- Versao
- Icone (.ico)
- Dados de instalador (se usar NSIS Installer)
5. No Target Manager, selecione:
- Target: `Windows`
- Output: `VM` para teste rapido, `YYC` para build final
6. Rode testes com o botao Play.
7. Para gerar aplicativo, use `Build > Create Executable`.
8. Escolha formato:
- `Installer` (instalador)
- `Package as Zip` (recomendado para Steam)
9. Salve em uma pasta de distribuicao.
10. Abra o pacote gerado e teste em um segundo PC antes de publicar.

## B) Android (.apk / .aab)

1. Confirme no seu plano/licenca que export Android esta habilitado.
2. Instale Android Studio + SDK/NDK/JDK conforme o guia de SDK da versao do seu GameMaker.
3. No GameMaker, abra `File > Preferences > Platform Settings > Android` e configure caminhos.
4. Em `Game Options > Android`, configure:
- Package name (ex.: `com.seuestudio.estoquecoop`)
- Version Code / Version Name
- Min / Target / Compile SDK
- Keystore de assinatura
5. No Target Manager, selecione:
- Target: `Android`
- Output: `YYC` (recomendado final)
- Device: telefone conectado (para teste)
6. Clique Play para testar no aparelho.
7. Gere build final em `Build > Create Executable` e escolha:
- `.apk` para instalacao direta e lojas que aceitam APK
- `.aab` para Google Play
8. Envie o arquivo final para a loja desejada com metadados, icones, screenshots e classificacao etaria.

## C) Checklist de Release (recomendado)

1. Build final em YYC.
2. FPS estavel em gameplay com 2 jogadores.
3. Sem erros de console durante 20+ minutos de teste.
4. Fluxo completo de rooms funcionando.
5. Botao de co-op e minimapas validados.
6. Icones, nome e versao corretos no pacote final.

## D) Referencias oficiais (GameMaker)

- Required SDKs: https://gamemaker.io/en/help/articles/gamemaker-s-required-sdks
- Setting Up For Windows: https://gamemaker.io/help/articles/setting-up-for-windows
- Windows - Compiling Your App: https://gamemaker.io/en/help/articles/windows-compiling-your-app
- Setting Up For Android: https://gamemaker.io/help/articles/setting-up-for-android
- Android - Compiling Your App: https://gamemaker.io/help/articles/android-compiling-your-app
