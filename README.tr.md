<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/icon_dark.svg">
  <img src="docs/icon.svg" width="112" height="112" alt="Byte Rider Plugin Library simgesi">
</picture>

# Byte Rider Plugin Library

**BYTE'ın tüm JetBrains Rider eklentileri tek adreste.**

<a href="README.md">English</a> · <b>Türkçe</b>

</div>

## Eklentiler

| Eklenti | Ne yapar | Rider |
|---|---|---|
| [FBX Diff Viewer](https://github.com/sertacdincel-byte/rider-fbx-diff/blob/main/README.tr.md) | FBX modellerini 3D görüntüleme ve yan yana karşılaştırma | 2026.2+ |
| [FairyGUI Preview](https://github.com/sertacdincel-byte/rider-fairygui-preview/blob/main/README.tr.md) | FairyGUI bileşenlerinin canlı önizlemesi ve görsel karşılaştırması | 2026.2+ |
| [Luban Table Viewer](https://github.com/sertacdincel-byte/rider-luban-table-viewer/blob/main/README.tr.md) | Luban ikili verisini tablo olarak gösterme ve satır satır karşılaştırma | 2026.2+ |
| [Merge Without Checkout](https://github.com/sertacdincel-byte/rider-merge-without-checkout/blob/main/README.tr.md) | Git dallarını checkout yapmadan birleştirme | 2026.3+ |
| [Plastic Log](https://github.com/sertacdincel-byte/rider-plastic-log/blob/main/README.tr.md) | Unity Version Control geçmişi, dalları ve birleştirmeleri Rider içinde | 2026.3+ |
| [Unity Scene Diff](https://github.com/sertacdincel-byte/rider-unity-scene-diff/blob/main/README.tr.md) | Unity sahne ve prefab'larının okunur karşılaştırması | 2026.3+ |

## Kurulum

1. Rider'da **Settings → Plugins** ekranını aç, üstteki **⚙** simgesine tıkla ve **Manage Plugin Repositories…** seç.
2. **+** düğmesine bas, bu adresi yapıştır ve **OK** de:

   ```
   https://raw.githubusercontent.com/sertacdincel-byte/byte-rider-plugin-library/main/updatePlugins.xml
   ```

3. **Marketplace** sekmesinde eklentiyi adıyla ara ve **Install** düğmesine bas. Yalnızca bu kütüphaneyi görmek için filtre simgesine tıkla, **Repository** altından bu adresi seç.
4. Rider'ı yeniden başlat.

Bu yolla kurduğun eklentilerin güncellemeleri Rider üzerinden gelir.

## Bir eklentiyi zaten kendi adresinden mi kullanıyorsun?

Hiçbir şey değişmez, güncellemeleri oradan almaya devam eder. Rider her eklentinin hangi adresten kurulduğunu hatırlar; bu yüzden kütüphaneyi eklemek eklentiyi buraya taşımaz.

Geçmek için önce kütüphane adresini ekle. Sonra her eklenti için **Settings → Plugins → Installed** altında eklentiyi seç ve **Additional Info** içindeki **Updates from** alanını kütüphane adresine çevir. Eski adresleri ancak bundan sonra sil.

**28 Aralık 2026'dan önceki sürümlerin** eklenti kimlikleri farklıdır, bu yüzden Rider yenilerini güncelleme olarak sunmaz. Her eklentiyi bu kütüphaneden bir kez kur ve Rider'ı yeniden başlat: yeni sürüm eskisinin yerine geçer ve güncellemelerini buradan alır.

## Geliştirme

`updatePlugins.xml` otomatik üretilir, elle düzenleme. Ayrıntılar [İngilizce README](README.md#development) içinde.
