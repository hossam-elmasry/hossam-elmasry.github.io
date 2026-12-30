# علم ينتفع به

صفحة واحدة ثابتة: مصادر عربية نافعة، مرتبة في أحد عشر قسمًا، كل رابط يفتح عند صاحبه.
لا خادم، لا قاعدة بيانات، لا تتبّع، ولا JavaScript إطلاقًا.

## الملفات

| الملف | وظيفته |
|---|---|
| `index.html` | كل المحتوى: الترويسة، الواجهة، الأقسام السبعة، التذييل. |
| `styles.css` | التنسيق كله: الألوان، الخطوط، الشبكة، الوضع الداكن. |
| `fonts/` | خطا الموقع محليًا: Amiri للعناوين، IBM Plex Sans Arabic للنص. |
| `deploy.sh` | النشر على GitHub Pages بتوكن. |

## إضافة مصدر جديد

افتح `index.html`، ابحث عن القسم الذي تريده (مثلًا `id="books"`)، وانسخ بطاقة كاملة:

```html
<article class="card">
  <a class="card-link" href="https://example.com/" target="_blank" rel="noopener">
    <span class="card-src">اسم الموقع</span>
    <h3 class="card-title">عنوان قصير للرابط</h3>
    <p class="card-desc">سطر أو سطران يصفان ما يجده الزائر هناك.</p>
    <span class="card-host">example.com</span>
  </a>
</article>
```

ثم غيّر الرابط والعنوان والوصف. البطاقات تصطف تلقائيًا: عمود على الهاتف، عمودان على الشاشات الكبيرة.

## المعاينة محليًا

```bash
python3 -m http.server 8000
# ثم افتح http://localhost:8000
```

## النشر

```bash
GITHUB_TOKEN=xxxx ./deploy.sh
```

التوكن من GitHub: Settings → Developer settings → Personal access tokens، بصلاحية `Contents: Read and write` على مستودع `hossam-elmasry.github.io`.
