# Infraestrutura como Código (IaC) — Linux

Projeto desenvolvido durante o Bootcamp Jornada DevOps com AWS - Impulso, da DIO. O objetivo é automatizar a criação de diretórios, grupos, usuários e permissões no Linux com Bash Script.

## Estrutura de acesso

| Diretório | Proprietário | Grupo | Permissões | Usuários |
|---|---|---|---|---|
| /publico | root | root | 777 | Todos |
| /adm | root | GRP_ADM | 770 | carlos, maria, joao |
| /ven | root | GRP_VEN | 770 | debora, sebastiana, roberto |
| /sec | root | GRP_SEC | 770 | josefina, amanda, rogerio |

## Execução

Em uma máquina Linux de laboratório, sem usuários e grupos conflitantes:
bash -n iac.sh
chmod +x iac.sh
sudo ./iac.sh


## Validação

ls -ld /publico /adm /ven /sec
getent group GRP_ADM GRP_VEN GRP_SEC
id carlos
sudo -u carlos touch /adm/teste.txt
sudo -u carlos ls /ven


O último comando deve retornar `Permission denied`.

## Limitações

- O script é destinado ao primeiro provisionamento e não é idempotente.
- A remoção de recursos anteriores ainda não foi implementada, para evitar exclusão acidental de dados.
- Não são definidas senhas para os usuários.
- A validação de sintaxe não substitui os testes de execução em uma máquina Linux.

O modo 777 no diretório público atende ao exercício, mas não é uma recomendação geral de segurança para produção.
