# SAAD ENGINEERING Main Department

SAAD ENGINEERING Main Department-এ কোম্পানির নাম, tagline, logo ও header banner সেট করে quotation, invoice, delivery challan, purchase এবং stock পরিচালনা করুন।

## ব্যবহার

- `Settings & backup`-এ কোম্পানির নাম, tagline, address, phone, email, logo ও header banner দিন। Stock cost দেখার password-ও এখান থেকে বদলানো যায়।
- `Quotation`-এ document reference, date, attention, customer address, subject, intro, একাধিক item, discount ও tax দিন; print বা invoice তৈরি করুন।
- `Invoice`-এ PO number, গ্রাহক, একাধিক item এবং payment status দিয়ে bill তৈরি ও print করুন। Stock Report থেকে `Invoice-এ নিন` করলে item-এর balance কমে।
- `Delivery Challan`-এ PO, customer address, challan/order no. ও একাধিক delivery item লিখে print করুন।
- `Purchase (Stock In)`-এ supplier ও একাধিক product entry দিন; Part No বা নাম মিলে গেলে আগের stock-এ যোগ হবে। পণ্যের ছবিও যোগ করা যায়।
- `Stock Report`-এ item অনুযায়ী IN, OUT, balance, product photo ও restock অবস্থা দেখুন। `Excel export` CSV ফাইল তৈরি করে, যা Excel-এ খোলা যাবে। ক্রয়মূল্য প্রথমে `1234`; Settings থেকে নিজের password দিন।
- `Settings & backup` থেকে JSON backup download বা restore করুন।

## Online database setup (Supabase)

Online sync চালু করতে একটি free Supabase project দরকার:

1. Supabase project-এর SQL Editor-এ `supabase-setup.sql` একবার run করুন। এতে authenticated account-প্রতি private data row এবং Row Level Security তৈরি হয়।
2. Supabase project URL ও **publishable key** `supabase-config.js`-এ বসান। `service_role` বা secret key কখনো browser code-এ দেবেন না।
3. GitHub Pages update হলে প্রথম device-এ company email/password দিয়ে account তৈরি করুন। Email confirmation চালু থাকলে confirmation link-এ ফিরতে `https://lutfarbabu-ops.github.io/**` Supabase Auth-এর Redirect URLs-এ যোগ করুন।
4. সব device-এ একই company account দিয়ে sign in করুন। এভাবে business data online থাকবে এবং live updates অন্য device-এ আসবে।

Supabase Free plan $0, তবে এক সপ্তাহ inactivity হলে project pause হতে পারে এবং automatic database backups Free plan-এ নেই। নিয়মিত JSON backup রাখুন। এই project তৈরি ও configuration সম্পন্ন না করা পর্যন্ত app আগের মতো browser-local storage-এ চলবে।

