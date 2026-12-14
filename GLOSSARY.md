# Terimler Sözlüğü

Bu sözlük, Python dokümantasyonunun Türkçe çevirisinde kullanılan terimleri listeler.
Bir terimi çevirmeden önce buraya bakın.
Terim burada yoksa depodaki mevcut `msgstr` girdilerinde nasıl çevrildiğine bakın
ve yeni terimi bu dosyaya ekleyen bir pull request açın.

Yazım için [Türk Dil Kurumu Sözlüğü](https://sozluk.gov.tr/) esas alınır.

## Kararlaştırılmış terimler

| İngilizce | Türkçe | Not |
| --- | --- | --- |
| argument | argüman | |
| bytecode | bayt kodu | |
| callable | çağrılabilir | |
| class | sınıf | |
| context manager | bağlam yöneticisi | |
| decorator | dekoratör | |
| deprecated | kullanımdan kaldırıldı | |
| dictionary | sözlük | |
| encoding | kodlama | |
| expression | ifade | |
| facilities | olanak | |
| file object | dosya nesnesi | |
| instance | örnek | |
| interpreter | yorumlayıcı | |
| iterator | yineleyici | |
| library | kütüphane | |
| list | liste | |
| loop | döngü | |
| module | modül | |
| namespace | ad alanı | |
| object | nesne | |
| operator | operatör | |
| package | paket | |
| parameter | parametre | |
| parsing | ayrıştırma | |
| scope | kapsam | |
| service | servis | `hizmet` değil; `library/time.po` ile tutarlı. |
| standard library | standart kütüphane | |
| string | dize | `metin` değil. `str` türünün adı olduğu yerde ``str`` olarak kalır. |
| subclass | alt sınıf | |
| thread | iş parçacığı | |
| token | belirteç | |
| variable | değişken | |
| warning | uyarı | |

## Karar bekleyen terimler

Bu terimler depoda birden fazla şekilde çevrilmiş.
Parantez içindeki sayılar, terimi içeren çevrilmiş girdilerden kaçında o karşılığın geçtiğini gösterir (Aralık 2026).
Karar verilene kadar çevirdiğiniz dosyada zaten kullanılan karşılığı koruyun.

| İngilizce | Kullanılan karşılıklar | Not |
| --- | --- | --- |
| attribute | nitelik (69), öznitelik (35), özellik (23) | |
| built-in | yerleşik (59), gömülü (28) | |
| boolean | `bool` / boolean olarak bırakılmış | |
| coroutine | eşyordam (5), coroutine (8) | |
| exception | istisna (111), hata (41), özel durum (21) | |
| function | fonksiyon (331), işlev (132) | |
| generator | üreteç (7), jeneratör (6), oluşturucu (3) | |
| immutable / mutable | değiştirilemez (11) / değişmez (7); değiştirilebilir (15) / değişebilir (3) | |
| integer | tamsayı (39), tam sayı (37) | TDK yazımı: `tam sayı`. |
| iterable | yinelenebilir (24), iterable (25) | |
| keyword | anahtar kelime (48), anahtar sözcük (27) | İkisi de TDK'da var. |
| method | yöntem (103), metot (52), metod (49) | TDK yazımı: `metot`; `metod` yanlış. |
| statement | ifade (70), deyim (36) | `expression` da `ifade` olduğundan ikisi karışıyor. |
| syntax | sözdizimi (38), söz dizimi (11) | TDK yazımı: `söz dizimi`. |
| tuple | tuple (44), demet (25) | |
