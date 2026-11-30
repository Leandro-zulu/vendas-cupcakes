# 1. Entra na pasta do projeto
cd vendas-cupcakes

# 2. Inicia o repositório Git local (caso ainda não esteja iniciado)
git init
git branch -M main

# 3. Liga ao teu repositório remoto no GitHub
git remote add origin https://github.com/Leandro-zulu/vendas-cupcakes.git

# 4. Verifica o estado e adiciona os ficheiros
git status
git add .

# 5. Cria o commit
git commit -m "feat: adiciona codigo completo do sistema e documentacao revisada (T1/T2)"

# 6. Envia para o GitHub (se o repositório já tiver commits remotos, usa git pull --rebase origin main antes)
git push -u origin main