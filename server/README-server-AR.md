# السيرفر

ملف السيرفر الكامل: **`sudden-attack-server.zip`** في صفحة Releases.

## الخطوات

1. فك ضغط `sudden-attack-server.zip` في فولدر `server`.
2. افتح `Config.ini` وعدّل:

```
[SERVER]
IP = 0.0.0.0
Port = 12000

DB_Conn = Provider='sqloledb';Data Source='.\SQLEXPRESS';Initial Catalog='LOW_DB';User Id = 'sa';Password = 'الباسورد بتاعك'
```

- `IP`: `0.0.0.0` يسمع على كل الشبكات، `127.0.0.1` محلي بس.
- `Data Source`: اسم SQL Server عندك.
- `Initial Catalog` لازم يكون **LOW_DB** (نفس اللي سكربت `schema.sql` بيعمله).
- `User Id` / `Password`: حساب SQL. لو Windows Authentication: `Integrated Security=SSPI` بدل الاتنين دول.

3. لو هتلعب من جهاز تاني: افتح بورت **12000** في الفايروول (Inbound, TCP).
4. شغّل `run-server.bat` — أو `GameServerDebug.exe` من جوه الفولدر نفسه.

## الملفات

| الملف | إيه فيه |
|---|---|
| `GameServerDebug.exe` | السيرفر مبني من سورسنا: نظام الكلان + الشوب من `Shop.ini` |
| `GameServerDebug.exe.original` | نسخة ٢٠٠٧ الأصلية، للرجوع لو احتجت |
| `Config.ini` | IP وبورت السيرفر واتصال الداتابيز ومسارات اللوجات |
| `Table.ini` | قواعد النقط والنتائج لكل نوع لعب |
| `Shop.ini` | أسعار الشوب ومدده — تعدّله وتشغّل السيرفر تاني، من غير أي بناء |
| `Chatting\`, `RecordFail\` | فولدرات اللوجات اللي السيرفر بيكتب فيها |

## اللي متجرب واللي لأ

- السيرفر اتبنى من السورس بنجاح (نفس تشغيل الكلاينت).
- ما اتجربش تشغيل حقيقي واتصال كلاينت بيه.
