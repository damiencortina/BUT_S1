# TP3

## Telnet

Ancètre de SSH (1969) abandonné aujourd'hui car non chiffré.

Telnet est en 2 parties : 
* partie client (inetd_telnet)
* partie server (inetd_telnetd) d pour daemon

Certains usages de telnet peuvent être remplacés par netcat.

### Wireshark

Permet d'analyser le réseau

> Attention quand on modifie le groupe du user courant, il faut fermer la session et la rouvrir ou alors `su user` pour se conncter sur sois même (valable uniquemenet dans la fenètre de terminal dans laquelle la commande est lancée)

### Filezilla

Peut fonctionner via FTP ou SSH

### SSH

**ssh** contrairement à ftp et telnet est sécurisé (un renifleur comme wireshark permet de voir l'identifiant et le mot de passe passer sur le reseau)