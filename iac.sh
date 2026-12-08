#!/bin/bash
set -e
export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

if [ "$EUID" -ne 0 ]; then
    echo "Execute este script como root."
    exit 1
fi

# Diretórios
mkdir -p /publico /adm /ven /sec

# Grupos
groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

# Usuários
useradd carlos -c "Carlos" -m -g GRP_ADM -s /bin/bash
useradd maria -c "Maria" -m -g GRP_ADM -s /bin/bash
useradd joao -c "Joao" -m -g GRP_ADM -s /bin/bash

useradd debora -c "Debora" -m -g GRP_VEN -s /bin/bash
useradd sebastiana -c "Sebastiana" -m -g GRP_VEN -s /bin/bash
useradd roberto -c "Roberto" -m -g GRP_VEN -s /bin/bash

useradd josefina -c "Josefina" -m -g GRP_SEC -s /bin/bash
useradd amanda -c "Amanda" -m -g GRP_SEC -s /bin/bash
useradd rogerio -c "Rogerio" -m -g GRP_SEC -s /bin/bash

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
