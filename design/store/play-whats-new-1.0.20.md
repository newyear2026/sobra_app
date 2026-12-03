# Play “What's new” — 1.0.20 (build 33)

Copy the language-tagged block into the Play Console release notes. Each locale
is under 500 characters, excluding the tags. Locale codes follow the existing
store release-note files.

```text
<es-419>
• Añade varios artículos a una sola meta de ahorro, ordénalos y consulta tus compras y el saldo restante.
• ¡Llegaron Ajolote y el Tapete de nube! Desbloquea cada uno para siempre viendo 2 anuncios.
• Mejoramos la carga de anuncios y la estabilidad de la app.
</es-419>
<en-US>
• Add multiple items to one savings goal, set their order, and track purchases and the remaining balance.
• Meet Axolotl and the Cloud Rug! Watch 2 ads for each to unlock them permanently.
• Improved ad loading and app stability.
</en-US>
<pt-BR>
• Adicione vários itens a uma só meta de economia, escolha a ordem e acompanhe as compras e o saldo restante.
• Chegaram o Axolote e o Tapete de nuvem! Assista a 2 anúncios para desbloquear cada um para sempre.
• Melhoramos o carregamento dos anúncios e a estabilidade do app.
</pt-BR>
<ko-KR>
• 한 저축 목표에 여러 물건을 담고, 순서를 정하고, 구매 내역과 남은 금액을 확인할 수 있어요.
• 아홀로틀과 구름 러그가 찾아왔어요! 각각 광고 2회 시청으로 영구 획득할 수 있어요.
• 광고 로딩과 앱 안정성을 개선했어요.
</ko-KR>
<ja-JP>
• ひとつの貯金目標に複数のアイテムを追加して、順番や購入履歴、残りの金額を確認できるようになりました。
• ウーパールーパーと雲のラグが登場！それぞれ広告を2回見ると、ずっと使えます。
• 広告の読み込みとアプリの安定性を改善しました。
</ja-JP>
<de-DE>
• Füge mehrere Artikel zu einem Sparziel hinzu, lege ihre Reihenfolge fest und behalte Käufe und Restbetrag im Blick.
• Neu dabei: Axolotl und Wolkenteppich! Schalte beide mit jeweils 2 Werbevideos dauerhaft frei.
• Das Laden von Werbung und die Stabilität der App wurden verbessert.
</de-DE>
<fr-FR>
• Ajoute plusieurs articles à un seul objectif d’épargne, choisis leur ordre et suis tes achats et le solde restant.
• Découvre Axolotl et le Tapis nuage ! Regarde 2 publicités pour chacun et débloque-les définitivement.
• Le chargement des publicités et la stabilité de l’application ont été améliorés.
</fr-FR>
```

## Scope

- Describes multiple items within one savings goal, not multiple independent
  savings goals running concurrently.
- Axolotl and Cloud Rug each require two rewarded ads for permanent unlocking.
- Ad loading/retry and notification work fixes are included in this AAB. This
  wording does not promise ad availability or claim the intermittent emulator
  graphics stall has been fixed.
- Uses the existing localized character/item names from the app's ARB files.
- Prepared locally only; not posted to Play Console.
