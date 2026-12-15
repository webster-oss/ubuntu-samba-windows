# Acessando o compartilhamento pelo Windows

Com o Samba configurado e o IP do Ubuntu em mãos, o acesso pelo Windows é feito pelo Explorador de Arquivos.

## Acesso direto

1. Abra o **Explorador de Arquivos**.
2. Na barra de endereço, digite `\\192.168.1.50\compartilhado` (troque pelo IP e nome reais).
3. Informe o usuário e a senha criados com `smbpasswd`.
4. Marque a opção de lembrar as credenciais apenas em computador pessoal e confiável.

Usar o IP evita depender da descoberta de rede, que nem sempre mostra o servidor Linux na lista "Rede" do Windows.

## Mapear como unidade de rede

Para a pasta virar uma unidade, por exemplo `Z:`:

1. No Explorador, clique em **Este Computador** → **Mapear unidade de rede**.
2. Escolha a letra e informe `\\192.168.1.50\compartilhado`.
3. Marque **Reconectar na entrada** para manter após reiniciar.

Pelo terminal do Windows:

```powershell
net use Z: \\192.168.1.50\compartilhado /persistent:yes
```

Para remover:

```powershell
net use Z: /delete
```

## Testes rápidos no Windows

```powershell
ping 192.168.1.50
Test-NetConnection 192.168.1.50 -Port 445
```

A porta **445/TCP** é a do SMB moderno. Se o ping responde mas a porta 445 não, o problema está no serviço Samba ou no firewall do Ubuntu, não na rede.

## Credenciais salvas

Se o Windows guardar uma senha errada e parar de perguntar, abra o **Gerenciador de Credenciais** → **Credenciais do Windows** e remova a entrada do IP do servidor. Na próxima tentativa ele pedirá usuário e senha de novo.
