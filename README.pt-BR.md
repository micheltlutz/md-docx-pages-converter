# Ferramenta Markdown para DOCX / Pages

Este projeto e um starter kit para converter arquivos Markdown em `.docx` com Pandoc e, no macOS, gerar tambem um `.pages` usando Apple Pages.

Use o [`README.md`](./README.md) como ponto de entrada rapido. Este arquivo detalha instalacao, uso e troubleshooting em portugues.

## O Que Esta Incluido

- `md-to-docx.sh`: script Bash para macOS/Linux
- `md-to-docx.ps1`: script PowerShell para Windows
- `md-to-pages.sh`: fluxo macOS-only para gerar `.pages`
- `template.docx`: template de referencia usado pelo Pandoc
- `template.pages`: arquivo base de referencia para uso no Apple Pages
- `examples/sample.md`: markdown de exemplo para testes

## Instalacao do Pandoc

Referencia oficial:

- [Pandoc - Installing pandoc](https://pandoc.org/installing.html)

Opcoes comuns:

### macOS

```bash
brew install pandoc
```

### Windows

```powershell
winget install --source winget --exact --id JohnMacFarlane.Pandoc
```

### Linux

Use o gerenciador de pacotes da sua distribuicao ou siga as instrucoes oficiais do Pandoc.

Depois, valide a instalacao:

```bash
pandoc --version
```

## Estrutura do Projeto

```text
.
|-- README.md
|-- README.pt-BR.md
|-- README.en.md
|-- md-to-docx.sh
|-- md-to-docx.ps1
|-- md-to-pages.sh
|-- template.docx
|-- template.pages
`-- examples/
    |-- README.md
    |-- sample.md
    `-- output/
```

## Uso no macOS/Linux

De permissao de execucao aos scripts:

```bash
chmod +x ./md-to-docx.sh ./md-to-pages.sh
```

Gerar `.docx`:

```bash
./md-to-docx.sh examples/sample.md examples/output
```

Gerar `.pages` no macOS:

```bash
./md-to-pages.sh examples/sample.md examples/output
```

## Uso no Windows

Gerar `.docx` com PowerShell:

```powershell
.\md-to-docx.ps1 .\examples\sample.md .\examples\output
```

Se a politica de execucao bloquear o script, rode:

```powershell
powershell -ExecutionPolicy Bypass -File .\md-to-docx.ps1 .\examples\sample.md .\examples\output
```

## Como Cada Template Entra no Fluxo

### `template.docx`

Esse arquivo e aplicado automaticamente pelo Pandoc com `--reference-doc`, entao estilos de titulos, tabelas, listas e tipografia podem ser centralizados nele.

### `template.pages`

Esse arquivo acompanha o projeto como base de referencia para o Apple Pages. O fluxo automatizado de `.pages` usa o Pages para importar o `.docx` gerado e salvar um arquivo `.pages`.

Importante:

- o Pages nao oferece um equivalente direto ao `reference-doc` do Pandoc para aplicar um arquivo `.pages` externo da mesma forma automatica
- por isso, o `template.pages` deve ser entendido como arquivo starter/de referencia para refinamento visual e ajustes finais no Pages

## Exportacao Direta para PDF

E possivel exportar direto para PDF com Pandoc:

```bash
pandoc examples/sample.md -o examples/output/sample.pdf
```

Normalmente o Pandoc usa um engine de PDF, como LaTeX, para gerar esse arquivo. Dependendo do seu ambiente, pode ser necessario instalar esse componente adicional.

Dependendo do motor PDF instalado e do layout do documento, pode ser necessario ajustar quebras de pagina manualmente para obter um acabamento melhor. Isso costuma acontecer mais em documentos com muitas tabelas, imagens ou secoes longas.

## Exemplo Incluso

O arquivo `examples/sample.md` foi adicionado para dar start no uso da ferramenta. Ele cobre elementos comuns como:

- titulos
- listas
- tabelas
- bloco de codigo
- quebra de pagina

Use esse exemplo como base e adapte a estrutura conforme o seu projeto.

## Troubleshooting

### `pandoc` nao encontrado

- confirme a instalacao com `pandoc --version`
- feche e reabra o terminal se necessario
- valide se o binario entrou no `PATH`

### `template.docx` nao encontrado

- confirme que `template.docx` esta na mesma pasta dos scripts

### Erro no PowerShell

- tente executar com `ExecutionPolicy Bypass`
- confira se o caminho do arquivo `.md` esta correto

### Erro no Pages

- o fluxo `.pages` e somente para macOS
- confirme que o Apple Pages esta instalado
- se o arquivo abrir com pequenas diferencas visuais, finalize os ajustes no Pages usando `template.pages` como referencia
