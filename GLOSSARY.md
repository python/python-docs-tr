# Terimler Sözlüğü

Bu sözlük, Python dokümantasyonunun Türkçe çevirisinde kullanılan terimleri listeler.
Bir terimi çevirmeden önce buraya bakın.
Terim burada yoksa depodaki mevcut `msgstr` girdilerinde nasıl çevrildiğine bakın
ve yeni terimi bu dosyaya ekleyen bir pull request açın.

Yazım için [Türk Dil Kurumu Sözlüğü](https://sozluk.gov.tr/) esas alınır.
Diğer çeviri kuralları [STYLE_GUIDE.md](STYLE_GUIDE.md) dosyasındadır.
Transifex üzerinden çeviri yapanlar da bu sözlüğe uyar.

## Kararlaştırılmış terimler

| İngilizce | Türkçe | Not |
| --- | --- | --- |
| argument | argüman | |
| attribute | nitelik | `object.attribute` anlamında. `property` için `özellik` kullanılır. |
| boolean | Boolean | Çevrilmez. Tür adı olduğu yerde ``bool`` olarak kalır. |
| built-in | yerleşik | `gömülü` değil; `embedded` ile karışır. |
| bytecode | bayt kodu | |
| callable | çağrılabilir | |
| class | sınıf | |
| context manager | bağlam yöneticisi | |
| coroutine | coroutine | Çevrilmez. Ekler kesme işaretiyle eklenir: `coroutine'ler`. |
| decorator | dekoratör | |
| deprecated | kullanımdan kaldırıldı | |
| dictionary | sözlük | |
| encoding | kodlama | |
| exception | istisna | Gerekirse bağlama göre parantez içinde açıklama eklenebilir. |
| expression | ifade | `statement` için `deyim` kullanılır. |
| facilities | olanak | |
| file object | dosya nesnesi | |
| function | fonksiyon | Fonksiyon nesnesinin kendisi için `fonksiyon`. Bir şeyin ne iş yaptığından söz ederken ("a t-string *functions* as a deferred f-string") `işlev`. |
| generator | üreteç | |
| immutable | değiştirilemez | `değişmez` değil. |
| instance | örnek | |
| integer | tam sayı | `tamsayı` değil. |
| interpreter | yorumlayıcı | |
| iterable | yinelenebilir | |
| iterator | yineleyici | |
| keyword | anahtar kelime | |
| library | kütüphane | |
| list | liste | |
| loop | döngü | |
| method | metot | Bir sınıfın metodu (`Class.method`) için `metot` (çekimde `metodu`, `metoda`). Bir işi yapma biçimi anlamında `yöntem`. `metod` yazımı yanlış. |
| module | modül | |
| mutable | değiştirilebilir | `değişebilir` değil. |
| namespace | ad alanı | |
| object | nesne | |
| operator | operatör | |
| package | paket | |
| parameter | parametre | |
| parsing | ayrıştırma | |
| property | özellik | |
| scope | kapsam | |
| service | servis | `hizmet` değil; `library/time.po` ile tutarlı. |
| standard library | standart kütüphane | |
| statement | deyim | `expression` için `ifade` kullanılır. |
| string | dize | `metin` değil. `str` türünün adı olduğu yerde ``str`` olarak kalır. |
| subclass | alt sınıf | |
| syntax | söz dizimi | `sözdizimi` değil. |
| thread | iş parçacığı | |
| token | token | Her anlamda çevrilmez: söz dizimi birimi de, `secrets` modülündeki güvenlik token'ı da. Ekler kesme işaretiyle eklenir: `token'lar`. |
| tuple | demet | Tür adı olduğu yerde ``tuple`` olarak kalır. |
| variable | değişken | |
| warning | uyarı | |

## Karar bekleyen terimler

Bir terim depoda birden fazla şekilde çevrilmişse ve henüz karar verilmemişse buraya eklenir.
Karar verilene kadar çevirdiğiniz dosyada zaten kullanılan karşılığı koruyun.

Şu anda karar bekleyen terim yok.
