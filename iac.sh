
#!/bin/bash

set -e
export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

if [ "$EUID" -ne 0 ]; then
    echo "Execute este script como root."
    exit 1
fi

# Senha inicial
read -r -s -p "Digite a senha inicial dos usuários: " SENHA
echo

if [ -z "$SENHA" ]; then
    echo "A senha não pode estar vazia."
    exit 1
fi

SENHA_HASH=$(printf '%s\n' "$SENHA" | openssl passwd -6 -stdin)
unset SENHA

# Diretórios
mkdir -p /publico /adm /ven /sec

# Grupos
groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

# Usuários - Administrativo
useradd carlos -c "Carlos" -m -g GRP_ADM -s /bin/bash -p "$SENHA_HASH"
useradd maria -c "Maria" -m -g GRP_ADM -s /bin/bash -p "$SENHA_HASH"
useradd joao -c "Joao" -m -g GRP_ADM -s /bin/bash -p "$SENHA_HASH"

# Usuários - Vendas
useradd debora -c "Debora" -m -g GRP_VEN -s /bin/bash -p "$SENHA_HASH"
useradd sebastiana -c "Sebastiana" -m -g GRP_VEN -s /bin/bash -p "$SENHA_HASH"
useradd roberto -c "Roberto" -m -g GRP_VEN -s /bin/bash -p "$SENHA_HASH"

# Usuários - Secretaria
useradd josefina -c "Josefina" -m -g GRP_SEC -s /bin/bash -p "$SENHA_HASH"
useradd amanda -c "Amanda" -m -g GRP_SEC -s /bin/bash -p "$SENHA_HASH"
useradd rogerio -c "Rogerio" -m -g GRP_SEC -s /bin/bash -p "$SENHA_HASH"

unset SENHA_HASH

# Alteração obrigatória da senha no primeiro login
passwd -e carlos
passwd -e maria
passwd -e joao

passwd -e debora
passwd -e sebastiana
passwd -e roberto

passwd -e josefina
passwd -e amanda
passwd -e rogerio

# Proprietários
chown root:root /publico
chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

# Permissões
chmod 777 /publico
chmod 770 /adm
chmod 770 /ven
chmod 770 /sec

echo "Provisionamento concluído com sucesso!"
