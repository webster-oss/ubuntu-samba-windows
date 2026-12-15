# Ubuntu com Samba para Windows

Repositório de estudos e laboratório de **Webster Alencar** sobre compartilhamento de arquivos entre **Linux Ubuntu** e **Windows** usando o **Samba**, que implementa o protocolo SMB no Linux.

Com o Samba, uma pasta do Ubuntu aparece na rede como uma pasta compartilhada comum do Windows: dá para abrir pelo Explorador de Arquivos, mapear como unidade de rede e controlar quem pode ler ou gravar.

## O que este laboratório cobre

- Instalação do Samba no Ubuntu Server ou Desktop
- Criação de usuário e pasta compartilhada
- Configuração do `smb.conf` com leitura e escrita controladas
- Acesso pelo Windows com `\\IP-do-servidor\pasta`
- Mapeamento de unidade de rede
- Firewall (UFW) e permissões de arquivos
- Segurança: SMB2/SMB3, senhas fortes e nada de acesso anônimo
- Diagnóstico dos erros mais comuns

## Conteúdo

| Pasta | Descrição |
| --- | --- |
| [`docs/`](docs/) | Instalação, configuração, acesso pelo Windows e troubleshooting |
| [`config/`](config/) | Exemplo comentado de compartilhamento para o `smb.conf` |
| [`scripts/`](scripts/) | Verificação rápida do serviço no Ubuntu |

## Guias

- [Instalação e configuração no Ubuntu](docs/instalacao-e-configuracao.md)
- [Acessando pelo Windows](docs/acesso-pelo-windows.md)
- [Segurança e permissões](docs/seguranca-e-permissoes.md)
- [Problemas comuns e soluções](docs/problemas-comuns.md)

> Faça o laboratório em máquina virtual ou rede local de estudo. Não exponha compartilhamentos SMB diretamente à internet.
