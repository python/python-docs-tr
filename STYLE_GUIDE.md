# Çeviri Kılavuzu

Bu kılavuz, Python dokümantasyonunu Türkçeye çevirirken uyulacak kuralları listeler.
Terimlerin karşılıkları için [GLOSSARY.md](GLOSSARY.md) dosyasına bakın.
Transifex üzerinden çeviri yapanlar da bu kılavuza ve sözlüğe uyar.

## Dil ve üslup

- Okura `siz` diye hitap edin: `kullanabilirsiniz`, `bakın`.
  `kullanabilirsin`, `bak` gibi `sen` biçimlerini kullanmayın.
- Yazımda [Türk Dil Kurumu Sözlüğü](https://sozluk.gov.tr/) esas alınır.
  Örneğin `tam sayı`, `söz dizimi`, `metot`.
- Cümleyi kelime kelime değil, anlamını koruyarak Türkçe cümle yapısıyla çevirin.

## Terimler

- Terimleri [GLOSSARY.md](GLOSSARY.md) dosyasındaki karşılıklarıyla çevirin.
  Terim sözlükte yoksa veya karar bekliyorsa,
  depodaki önceki çevirilerde kullanılan karşılığı kullanın.
- Okurun tanıması için bir terimin İngilizcesini ilk geçtiği yerde parantez içinde verebilirsiniz:
  `değiştirilemez (immutable)`.
- Çevrilmeyen İngilizce kelimelere, rollere, bağlantılara ve ` ``...`` ` içindeki değerlere
  ekler kesme işaretiyle eklenir:
  `token'lar`, `coroutine'ler`, `` :mod:`tkinter`'ın ``, ` ``buffer``'dan `.
- ``string`` ve ``str`` aynı şey değildir.
  ``string`` bir kavramdır ve `dize` diye çevrilir.
  ``str`` ise Python'daki türün adıdır ve olduğu gibi kalır.
  `tuple`, `bool` gibi diğer tür adları da aynı şekilde kalır.

## reST ve Sphinx işaretlemesi

- Bağlantı ve rol hedeflerini çevirmeyin, yoksa dokümantasyon build'i hata verir.
  - ``:ref:``, ``:term:``, ``:func:``, ``:mod:`` gibi rollerde hedef İngilizce kalmalıdır.
    Türkçe metin göstermek için `` :term:`dosya nesnesi <file object>` `` biçimini kullanın.
    Tek başına yazılmış `` :func:`len` `` olduğu gibi kalır.
  - `` `Documentation bugs`_ `` gibi isimli bağlantıların metnini değiştirmeyin,
    sondaki `_` işaretini de silmeyin.
- Rolleri ve değerleri `msgid` içindeki gibi yazın:
  rolün başındaki `:` ve rol adı kalır, ters tırnaklar (`` ` ``) dengeli olur.
  Ters tırnak yerine `'`, `''` ya da `"` kullanmayın.
- `msgid` `::` ile bitiyorsa `msgstr` de `::` ile biter.
  Bu işaret, ardından gelen kod bloğu için gereklidir.
- Kod örneklerini, ` ``...`` ` içindeki değişmez değerleri ve `%s`, `{name}` gibi yer tutucuları
  `msgid` içindeki hâliyle bırakın.

## `.po` dosyaları

- Yalnızca `msgstr` çevrilir.
  `msgid`, dosya başlığı ve `#:` satırları elle değiştirilmez.
  Poedit gibi araçların dosya başlığında yaptığı değişiklikleri commit etmeyin.
- `msgstr` içine İngilizce metin kopyalamayın.
  Yalnızca kod, API adları ve tür adları İngilizce kalır.
- `#, fuzzy` olarak işaretlenmiş girdiler build'de kullanılmaz.
  İşareti, çeviriyi kontrol edip güncelledikten sonra kaldırın.
- Commit atmadan önce `uv run powrap <dosya>` ve `uv run prek run --files <dosya>` çalıştırın.

## Kaynaklar

- İmla kuralları ve Türkçe anlamlar: [Türk Dil Kurumu](https://sozluk.gov.tr/)
- İngilizce-Türkçe sözlük: [Tureng](https://tureng.com/en/turkish-english)
