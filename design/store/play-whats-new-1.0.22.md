# Play “What's new” — 1.0.22 (build 35)

Copy the language-tagged block into the Play Console release notes. Each locale
is under 500 characters, excluding the tags. Locale codes follow the existing
store release-note files.

```text
<es-419>
• Inicio muestra primero lo que te queda del mes, la quincena o la semana. Lo que puedes gastar hoy va aparte.
• Al guardar un gasto o un ingreso ves cómo cambió tu dinero.
• Los ingresos van a tu presupuesto o a tus ahorros, tú eliges. Desde tu meta también puedes registrar lo que ahorraste.
</es-419>
<en-US>
• Home now leads with what's left for the month, half-month or week. What you can spend today has its own tile.
• Saving an expense or income shows how your money changed.
• Choose whether income goes to your budget or your savings, and record savings right from your goal.
</en-US>
<pt-BR>
• O Início agora mostra primeiro o que resta do mês, da quinzena ou da semana. O que você pode gastar hoje fica à parte.
• Ao salvar um gasto ou uma renda, você vê como seu dinheiro mudou.
• Escolha se a renda vai para o orçamento ou para a poupança, e registre o que guardou direto na sua meta.
</pt-BR>
<ko-KR>
• 홈에서 이번 달·반달·주에 남은 돈을 가장 먼저 보여 줘요. 오늘 쓸 수 있는 돈은 따로 보여 줘요.
• 지출이나 수입을 저장하면 돈이 어떻게 바뀌었는지 알려 줘요.
• 수입은 예산에 더할지 저축할지 고를 수 있고, 목표 화면에서 바로 저축을 기록할 수 있어요.
</ko-KR>
<ja-JP>
• ホームでは、今月・この半月・今週の残りを最初に表示します。今日使えるお金は別に表示します。
• 支出や収入を保存すると、お金がどう変わったかを表示します。
• 収入は予算に追加するか貯金するかを選べます。目標画面からそのまま貯金を記録できます。
</ja-JP>
<de-DE>
• Start zeigt jetzt zuerst, was dir im Monat, im halben Monat oder in der Woche übrig bleibt. Was du heute ausgeben kannst, steht extra.
• Beim Speichern einer Ausgabe oder Einnahme siehst du, wie sich dein Geld verändert hat.
• Einnahmen gehen ins Budget oder ins Ersparte – du entscheidest. Gespartes trägst du direkt bei deinem Ziel ein.
</de-DE>
<fr-FR>
• L’Accueil montre d’abord ce qu’il te reste pour le mois, la quinzaine ou la semaine. Ce que tu peux dépenser aujourd’hui est à part.
• Quand tu enregistres une dépense ou un revenu, tu vois comment ton argent a changé.
• Choisis si un revenu va au budget ou à l’épargne, et note ton épargne directement depuis ton objectif.
</fr-FR>
```

## Scope

- Answers the 2-star Play review on 1.0.21 (Galaxy A36) that read today's
  figure stopping at zero as expenses not coming off the monthly budget, and
  income as never reaching savings.
- The in-app Novedades card carries the first two lines (`releaseNote1022Cycle`,
  `releaseNote1022Saved`); the store text adds the goal's "record savings"
  button.
- No release highlight images: the change is in the numbers on Inicio, and the
  card's two lines say it.
- 1.0.17 dropped out of the in-app notes (five-version retention).
- Prepared locally only; not posted to Play Console.

## Review reply (after the update is live)

Reply to the 2-star review once 1.0.22 is in production. Draft (en, matching the
review's language):

> Thank you for telling us. You were right that it was hard to see: the big
> number showed only what was left for today, so it stayed at zero even though
> your expense did come off the month. In 1.0.22 Home leads with what is left
> for the whole month (or half-month / week), shows "spent X of Y" under it,
> and every saved expense or income tells you how the figure changed. Extra
> income can go to your budget or straight into savings and your goal. We hope
> you'll give it another try.
