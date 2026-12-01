# Como executar as listas 2 e 3

Requisitos: Python 3.11 ou posterior e Quarto CLI. Execute os comandos abaixo no PowerShell, na pasta raiz `listas_dados`.

```powershell
# Cria um ambiente isolado para as bibliotecas do trabalho.
python -m venv .venv

# Instala as bibliotecas usadas nos documentos.
.\.venv\Scripts\python.exe -m pip install -r requirements.txt

# Registra o kernel dentro do próprio ambiente, sem mudar kernels do usuário.
.\.venv\Scripts\python.exe -m ipykernel install --prefix .venv --name python3

# Faz o Quarto e o kernel python3 usarem o ambiente deste projeto.
$env:QUARTO_PYTHON = (Resolve-Path '.\.venv\Scripts\python.exe').Path
$env:PATH = "$(Resolve-Path '.\.venv\Scripts');$env:PATH"
$env:JUPYTER_PATH = (Resolve-Path '.\.venv\share\jupyter').Path

# Renderiza os scripts; cada HTML será salvo ao lado do respectivo QMD.
quarto render 2a_lista/2a_lista.qmd
quarto render 3a_lista/3a_lista.qmd
```

Na preparação desta entrega, o ambiente virtual reaproveitou as bibliotecas já instaladas por meio de `--system-site-packages`. Para uma instalação nova, os comandos acima criam um ambiente independente.

Os caminhos dos dados são relativos à pasta de cada QMD. O Quarto executa os blocos nessa pasta. Para executar manualmente os blocos em outro editor, selecione a pasta da lista como diretório de trabalho.

Os bancos SQL são recriados em memória. Cada atualização parte dos dados iniciais e não modifica os arquivos SQL. As notas zero são válidas. Os preços dos insumos são interpretados como reais por miligrama. Os HTML incorporam os recursos necessários à sua visualização e podem ser abertos sem Python ou conexão com a internet.

Os documentos seguem a estrutura e o estilo de `1a_lista/1a_lista.qmd`.
