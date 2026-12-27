# Zezinho Preguiça em: Gazeteando pelo Bairro!

**Versão 1.2** · 27/12/2026 · [o que mudou](#versões)

Jogo para **Atari 2600**, em cartucho de 32 KB. É segunda-feira, 7 da manhã, 1985. Zezinho saiu de casa com três fichas no bolso e devia ir para a escola. Foi para o fliperama.

![Abertura](imagens/abertura.png)

![O bairro visto de cima](imagens/bairro-lado-de-ca.png)

Gazeteie pelo bairro de segunda a sexta, fugindo do pai, do inspetor, do Juizado e do cachorro. No caminho há fliperamas, um videoclube e 10 minijogos, além de uma surpresa para quem aguentar a semana.

| | |
| --- | --- |
| ![Fliperama do lado de cá](imagens/fliperama-1.png) | ![Fliperama do lado de lá](imagens/fliperama-2.png) |
| ![Videoclube](imagens/videoclube.png) | ![EBdT, o minigame da pracinha](imagens/ebdt.png) |

## Como jogar

📖 **[Leia o manual completo](MANUAL.md)**: o bairro, os minijogos, as dicas e como gravar o cartucho.

- **No navegador:** baixe o [index.html](index.html) e abra no computador. O emulador já vem dentro.
- **Em um emulador de Atari 2600:** use o [Zezinho-Preguica.bin](cartucho/Zezinho-Preguica.bin). O formato é F4SC (32 KB com Superchip), NTSC.
- **Em um Atari de verdade:** o cartucho precisa aceitar F4SC. Veja [como gravar](MANUAL.md#para-gravar-o-cartucho).

| Joystick | No teclado | Ação |
| --- | --- | --- |
| Lados | Setas para os lados | Anda |
| Cima / Baixo | Setas para cima e para baixo | Muda de rua pela travessa |
| Botão | Espaço | Entra no prédio, atira, pula |
| Chave COLOR / B-W | Caixa Música | Liga e desliga a música |

## Como funciona

- O código é em assembly 6502, em 8 bancos de 4 KB, e usa os 128 bytes de RAM extra do Superchip. Está em `src/`.
- Os desenhos, os textos e as músicas são gerados por programas em Python, também em `src/`.
- O bairro é desenhado linha a linha, com o feixe da TV: `cmap.py` e `beam.py` calculam em que instante trocar cada cor.
- A página com o emulador é montada a partir de `web/`.

## Como compilar

Precisa de Linux, Python 3 com `Pillow` e do [dasm](https://github.com/dasm-assembler/dasm). Para montar a página, também do Node.js.

```sh
DASM=/caminho/do/dasm ./gerar.sh       # só o cartucho
DASM=/caminho/do/dasm ./gerar.sh web   # o cartucho e a página
```

## Versões

Para saber qual é a sua, olhe o rodapé da página do jogo. Se não houver número, é a 1.0.

- **1.2** (27/12/2026): o jogo ganhou um final.
  - Quem vence o Bispo da Batalha depois da sexta-feira vê o final.
  - Bispo da Batalha e Helicaos: faixa limpa fica vazia até a próxima leva. Ficar parado atirando não resolve mais.
  - Helicaos: o disco voador muda de faixa atrás de você.
  - Avenidoida: sair da pista custa uma vida, e sumiram os riscos que piscavam embaixo.
  - O tiro agora aparece em qualquer fundo.
- **1.1** (26/12/2026): correções nos minijogos.
  - Matamarciano: marcianos destruídos não voltam mais.
  - Pingaiada: o Zezinho desce de balcão em balcão, e os fregueses começam no fundo.
  - Ovo Caipira e Avenidoida: nada mais cai escondido atrás de outro objeto.
  - Submalucos, Corrreeee! e Bispo da Batalha: tiros e batidas valem na figura inteira.
  - Matamarciano e Submalucos: todas as fileiras de inimigos atiram.
- **1.0** (26/12/2026): primeira versão.

## Situação

Jogo completo, testado em emuladores. Ainda falta o teste em um Atari 2600 de verdade. Se você testar, conte como foi em [Issues](../../issues).

## Créditos

Criação: **Garrettimus**. Programação, gráficos e música feitos com o Claude.

Caça aos bugs: **Filipe Veiga**, que encontrou os erros dos minijogos.

Testes e sugestões: **Fernando "Bruce" Salvio**, que inspirou o final e as novas regras de Bispo da Batalha, Helicaos e Avenidoida.

O jogo é uma homenagem a *Lazy Jones*, de David Whittaker (1984). O original serviu de estudo e de homenagem: o código, os desenhos e as músicas do Zezinho foram feitos do zero. A história completa está no [manual](MANUAL.md#créditos).

## Licença

Você pode jogar, ver o código e repassar o jogo como ele é, com crédito e sem fins comerciais. Não pode distribuir versões modificadas. Veja [LICENSE.md](LICENSE.md) (CC BY-NC-ND 4.0).
