# Problemas comuns e soluções

## "O Windows não pode acessar \\IP\compartilhado"

Verifique em ordem:

1. O Ubuntu responde ao ping?
2. A porta 445 responde? No PowerShell: `Test-NetConnection <IP> -Port 445`
3. O serviço está ativo? No Ubuntu: `systemctl status smbd`
4. O firewall liberou o Samba? `sudo ufw status`
5. Os dois estão na mesma rede? Wi-Fi de convidados costuma isolar os aparelhos.

## Senha recusada mesmo estando certa

- A senha do Samba é definida com `smbpasswd`, não é automaticamente a senha de login do Ubuntu.
- Confirme que o usuário foi habilitado: `sudo smbpasswd -e <usuario>`
- Apague credenciais antigas no Gerenciador de Credenciais do Windows.
- Se o Windows insistir em enviar o usuário da conta Microsoft, informe o usuário no formato `.\webster` ou apenas o nome criado no Samba, conforme a tela de login.

## Consigo entrar, mas não gravar arquivos

- No `smb.conf`, confira `read only = no` ou inclua o usuário em `write list`.
- No Ubuntu, confira dono e permissões da pasta com `ls -ld /srv/compartilhado`.
- Depois de alterar o `smb.conf`, valide com `testparm` e reinicie: `sudo systemctl restart smbd`.

## O servidor não aparece em "Rede" no Windows

Isso é comum e não significa erro. A descoberta de rede é instável entre sistemas. Acesse direto pelo IP: `\\192.168.1.50\compartilhado`, e mapeie como unidade para não precisar digitar de novo.

## Ficou lento para copiar arquivos grandes

- Teste com cabo: Wi-Fi fraco é a causa mais frequente.
- Meça a vazão da rede local com iperf3 para separar rede de disco.
- Disco mecânico antigo ou USB lento no servidor também limita a cópia.
- Muitos arquivos pequenos copiam mais devagar que um arquivo grande do mesmo tamanho total.
