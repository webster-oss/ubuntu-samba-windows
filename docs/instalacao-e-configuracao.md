# Instalação e configuração do Samba no Ubuntu

Roteiro para compartilhar uma pasta do Ubuntu com computadores Windows na mesma rede local.

## 1. Atualizar e instalar

```bash
sudo apt update
sudo apt install samba
```

Confira se o serviço subiu:

```bash
systemctl status smbd
```

## 2. Criar a pasta compartilhada

```bash
sudo mkdir -p /srv/compartilhado
sudo chown $USER:$USER /srv/compartilhado
chmod 2770 /srv/compartilhado
```

O `2` inicial (setgid) faz arquivos novos herdarem o grupo da pasta, o que evita problemas de permissão entre usuários do mesmo compartilhamento.

## 3. Criar o usuário do Samba

O Samba usa senha própria, separada da senha de login do Linux, mas o usuário precisa existir no sistema:

```bash
sudo adduser --no-create-home --disabled-login webster
sudo smbpasswd -a webster
sudo smbpasswd -e webster
```

Troque `webster` pelo usuário desejado. A senha pedida pelo `smbpasswd` é a que será digitada no Windows.

## 4. Configurar o compartilhamento

Edite `/etc/samba/smb.conf` e adicione ao final o bloco de exemplo de [`config/compartilhado.conf`](../config/compartilhado.conf), ajustando caminho e usuários.

Antes de reiniciar, valide a sintaxe:

```bash
testparm
```

## 5. Reiniciar e liberar o firewall

```bash
sudo systemctl restart smbd nmbd
sudo ufw allow Samba
sudo ufw status
```

Se o UFW estiver desativado, o comando de liberação apenas registra a regra para quando ele for ativado.

## 6. Descobrir o IP do Ubuntu

```bash
hostname -I
```

Anote o endereço da rede local, por exemplo `192.168.1.50`. Ele será usado no Windows. Para uso contínuo, reserve esse IP no roteador ou configure IP fixo no Ubuntu, para o compartilhamento não "sumir" quando o DHCP trocar o endereço.
