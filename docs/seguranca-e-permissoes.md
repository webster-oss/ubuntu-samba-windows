# Segurança e permissões no Samba

Compartilhamento de arquivos é uma porta para os dados. Algumas regras simples evitam a maioria dos problemas.

## Regras básicas

- **Sem acesso anônimo:** `guest ok = no`. Quem acessa, se identifica.
- **Usuários nomeados:** `valid users` limita quem pode entrar no compartilhamento.
- **Senha forte e única** para cada usuário do Samba.
- **Somente leitura quando possível:** `read only = yes` para pastas de consulta; escrita só onde for necessária.
- **Nunca exponha SMB à internet:** portas 445 e 139 devem ficar apenas na rede local ou atrás de VPN.

## Versões do protocolo

O SMB1 é antigo, inseguro e deve permanecer desativado. Samba e Windows atuais negociam SMB2/SMB3 automaticamente. Para reforçar no `smb.conf`, na seção `[global]`:

```ini
server min protocol = SMB2
```

## Permissões: Samba + Linux

Duas camadas precisam permitir o acesso:

1. **Samba:** `valid users`, `read only`, `write list`.
2. **Sistema de arquivos:** dono, grupo e permissões da pasta no Ubuntu.

Se o Samba permite mas a pasta pertence a outro usuário sem permissão, o Windows mostrará "acesso negado". Para compartilhamentos de equipe, o padrão prático é:

```bash
sudo chgrp equipe /srv/compartilhado
sudo chmod 2770 /srv/compartilhado
```

E, no compartilhamento, `force group = equipe` para arquivos novos nascerem no grupo certo.

## Backup continua necessário

Pasta compartilhada não é backup: exclusão acidental ou ransomware no Windows pode apagar os arquivos do servidor. Mantenha cópia separada dos dados importantes, seguindo a ideia do backup 3-2-1.
