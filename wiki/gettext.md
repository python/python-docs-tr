# Gettext Araçları

Bu belgede, ``gettext`` araçlarının nasıl kurulacağı açıklanmaktadır.

## Sürüm

``powrap`` satırları ``msgcat`` ile sarar ve sonuç gettext sürümüne göre değişir. Bu depodaki dosyalar gettext 0.23 ve üstüyle sarılmıştır. Ubuntu 22.04 ve 24.04 ile gelen 0.21 sürümü satırları farklı sarar.

Sürümünüzü şu komutla görebilirsiniz:

```bash
msgcat --version
```

Sürümünüz eskiyse ``powrap check`` kontrolü pull request'inizde hata verebilir. Bu durumda kontrolün özet sayfasındaki yamayı uygulayın.

## Windows

Scoop, GNU araçlarını Windows'ta kullanmaya yarayan bir paket yöneticisidir. Scoop'u kullanarak ``gettext`` araçlarını yükleyebilirsiniz. Aşağıdaki komutları PowerShell'de çalıştırmanız gerekmektedir:

```powershell
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
irm get.scoop.sh | iex
scoop install gettext
```

## Linux

``apt`` paket yöneticisi kullanıyorsanız, gettext araçlarını şu komutla yükleyebilirsiniz:

```bash
sudo apt update
sudo apt install gettext
```

## macOS

``brew`` paket yöneticisi kullanıyorsanız, gettext araçlarını şu komutla yükleyebilirsiniz:

```zsh
brew update
brew install gettext
```
