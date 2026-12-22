# Python Dokümantasyonu Türkçe Çevirisi

[![discord](https://img.shields.io/badge/Discord-python--docs--tr-5865F2?style=for-the-badge&logo=Discord)](https://discord.gg/Af5z7JHshX) [![linkedin](https://img.shields.io/badge/LinkedIn-python--docs--tr-0A66C2?style=for-the-badge&logo=LinkedIn)](https://www.linkedin.com/company/python-docs-tr) [![gmail](https://img.shields.io/badge/GMail-python--docs--tr-EA4335?style=for-the-badge&logo=Gmail)](mailto:python.docs.tr@gmail.com)

## Dokümantasyon Katkı Anlaşması

Bu proje gönüllü çevirmenler ve python-docs-tr ekibi iş birliğinde sürdürülmektedir. Bu anlaşma, çeviri sürecindeki tüm katılımcıların haklarını ve sorumluluklarını tanımlamaktadır. Projeyi GitHub ve diğer halka açık mecralarda yayınlayarak ve projeye katkı veya iyileştirme yaparak, katkılarınızı CC0 lisansı altında PSF'in kullanımına sunmuş olursunuz. Karşılığında, çeviri yaptığınız kısım için halka açık olarak övgü toplayabilirsiniz. Eğer çeviriniz PSF tarafından kabul edilirse, (eğer isterseniz) [TRANSLATORS](TRANSLATORS) dosyasına isminizi ekleyerek bir yama gönderebilirsiniz. Yaptığınız katkı metinsel olmasa bile Python topluluğuna katılımınızı memnuniyetle karşılıyor ve herkesi katkı sağlamaya davet ediyoruz.

Çalışmanızı dokümantasyona dahil edilmek üzere PSF'e göndererek bu anlaşmayı kabul etmiş sayılırsınız.

## Çeviriye Katkıda Bulunmak

### Gereklilikler

- Bir [GitHub hesabı](https://github.com)
- Yüklü bir [Git](https://git-scm.com/) istemcisi
- ``.po`` dosyalarını düzenlemek için [poedit](https://poedit.net/) gibi bir program
- Yüklü bir [uv](https://docs.astral.sh/uv/getting-started/installation/) (uv gerekirse Python'ı kendisi indirir)

### Adımlar

#### Rezervasyon

Çeviri yapmak istediğiniz bir dosyaya rezervasyon oluşturmak için şu adımları izleyin:

1. `Issues > New issue > Rezervasyon` düğmelerini takip ederek rezervasyon formunu açın.
2. Başlıktaki foo/bar.po taslağını, çalışmak istediğiniz dosyanın yolu ile değiştirin ve formdaki alanları doldurun.
   - Örneğin, "builtins/functions.po üzerinde çalışmak istiyorum".
3. Create düğmesine tıklayarak rezervasyonunuzu oluşturun ve çeviriyi üstlenin.
   - Rezervasyon size atanır. Aynı dosya için açık bir rezervasyon varsa yeni issue kopya olarak kapatılır.
   - Bağlı bir pull request'i olmayan ve üç hafta boyunca hareket görmeyen rezervasyonlar ``stale`` etiketiyle işaretlenir, 10 gün içinde yorum yapılmazsa kapatılır.

#### Projeye ilk başlarken

1. Projeyi GitHub üzerinden forklayın.
2. Forkladığınız projeyi bilgisayarınıza klonlayın.
   - ``git clone https://github.com/<kullaniciadi>/python-docs-tr.git``
3. Ana projeyi ``upstream`` olarak ekleyin.
   - ``git remote add upstream https://github.com/python/python-docs-tr.git``
4. Çevirmek istediğiniz dosyanın ismiyle, ana projenin ``3.15`` branch'inden bir branch oluşturun.
   - Örneğin, ``builtins/functions.po`` dosyasını çevirmek istiyorsanız, ``builtins-functions`` adında bir branch oluşturun.
   - ``git fetch upstream``
   - ``git checkout -b builtins-functions upstream/3.15``
5. Gerekli paketleri yükleyin.
   - ``uv sync``
6. Syntax hatalarını commit öncesi otomatik kontrol eden ``prek`` 'i kurun.
   - ``uv run prek install``
   - Daha önce ``pre-commit install`` çalıştırdıysanız ``uv run prek install -f`` kullanın.


#### Çalışma döngüsü

1. Doğru branchte olduğunuzdan emin olun.
   - ``git checkout builtins-functions``
2. Çevirmek istediğiniz dosyayı poedit ile açın.
3. Çevirilerinizi yapın ve kaydedin.
4. Dosyayı projenin satır genişliğine göre yeniden sarın ve kontrolleri çalıştırın.
   - ``uv run powrap builtins/functions.po``
   - ``uv run prek run --files builtins/functions.po``
5. Çevirilerinizi kendi forkunuza yükleyin.
   - ``git add builtins/functions.po``
   - ``git commit -m "docs(builtins/functions): translate"``
   - ``git push origin builtins-functions``


#### Çeviri tamamlandıktan sonra

1. TRANSLATORS dosyasına isminizi ekleyin. (Çeviri kabul edilirse yaptığınız katkı için övgü toplayabilirsiniz.)
2. GitHub üzerinden çevirilerinizi göndermek için ``3.15`` branch'ine bir pull request oluşturun.
   - Aynı anda en fazla **3** açık pull request'iniz olabilir. Daha fazlasını açarsanız pull request'iniz ``too-many-prs`` etiketiyle işaretlenir. Yeni bir pull request açmadan önce açık olanlardan birinin birleştirilmesini ya da kapatılmasını bekleyin.
   - Pull request açıklamasına rezervasyon issue'nuzu ``closes #<issue numarası>`` biçiminde ekleyin. ``.po`` dosyası değiştiren ve bağlı bir issue'su olmayan pull request'ler ``needs-reservation`` etiketiyle işaretlenir ve kontrolden geçmez.
   - Pull request başlığını [Conventional Commits](https://www.conventionalcommits.org/tr/v1.0.0/) biçiminde yazın: ``docs(library/glob): translate``. Parantez içine çevirdiğiniz dosyanın yolunu ``.po`` uzantısı olmadan yazın. Pull request'ler birleştirilirken başlık commit mesajı olur, bu yüzden biçime uymayan başlıklar ``pr-title`` kontrolünden geçmez.
3. Çevirilerinizin kabul edilmesini bekleyin.
   - Bu süreçte çevirileriniz, uygunluğunu ve yazım hatalarını değerlendirmek için birkaç kişi tarafından incelenecektir.
   - İncelemenin sonucunda bazı değişiklikler yapmanız istenebilir.

### Dikkat Etmeniz Gerekenler

1. Çeviri yaparken yararlanabileceğiniz kaynaklar:
   - İmla kuralları ve Türkçe anlamlar: [Türk Dil Kurumu](https://sozluk.gov.tr/)
   - İngilizce-Türkçe terim çevirileri: [Bilkent Üniversitesi Bilişim Sözlüğü](http://cayfer.bilkent.edu.tr/~cayfer/bilisim-sozlugu/tbd-ing-trk-sozluk.htm)
   - İngilizce-Türkçe sözlük: [Tureng](https://tureng.com/en/turkish-english)
2. Çevirilerinizde terimlerin doğru kullanılmasına dikkat edin. Örneğin:
   - ``string`` ve ``str`` terimleri aynı şeyi temsil etmemektedir.
   - ``string`` terimi, Python'da metinleri temsil etmek için kullanılan bir veri tipi olup, ``str`` ise bu veri tipiyle ilgili fonksiyonlar ve metotlarda kullanılan bir kısaltmadır.
3. Terimleri [GLOSSARY.md](GLOSSARY.md) dosyasındaki karşılıklarıyla çevirin.
   - Örneğin, ``string`` terimi için ``dize`` ve ``metin`` çevirileri kullanılmıştır. Sözlükte ``dize`` seçildiği için ``dize`` terimini kullanın.
   - Terim sözlükte yoksa veya karar bekliyorsa, önceki çevirilerde kullanılan çeviriyi kullanın.
4. Bağlantı ve rol hedeflerini çevirmeyin, yoksa dokümantasyon build'i hata verir.
   - ``:term:``, ``:func:``, ``:mod:`` gibi rollerde hedef İngilizce kalmalıdır. Türkçe metin göstermek için `` :term:`dosya nesnesi <file object>` `` biçimini kullanın.
   - `` `Documentation bugs`_ `` gibi isimli bağlantıların metnini değiştirmeyin.
