# SAAD ENGINEERING Main Department

SAAD ENGINEERING-এর Main Department সফটওয়্যারে quotation, invoice, delivery challan, purchase / stock in এবং stock report পরিচালনা করুন।

## ব্যবহার

- `Quotation` থেকে customer name দিয়ে quotation তৈরি, status update, print অথবা invoice-এ convert করুন।
- `Invoice` থেকে customer name, description, amount ও payment status দিয়ে bill তৈরি ও print করুন।
- `Delivery Challan` দিয়ে customer delivery নথিভুক্ত ও print করুন।
- `Purchase (Stock In)`-এ item name লিখে supplier purchase নথিভুক্ত করুন; item-এর stock স্বয়ংক্রিয়ভাবে বাড়বে।
- `Stock Report`-এ বর্তমান quantity, stock value ও restock প্রয়োজন দেখুন।
- `Settings & backup` থেকে JSON backup download বা restore করুন।

## Online database setup (Supabase)

Online sync চালু করতে একটি free Supabase project দরকার:

1. Supabase project-এর SQL Editor-এ `supabase-setup.sql` একবার run করুন। এতে authenticated account-প্রতি private data row এবং Row Level Security তৈরি হয়।
2. Supabase project URL ও **publishable key** `supabase-config.js`-এ বসান। `service_role` বা secret key কখনো browser code-এ দেবেন না।
3. GitHub Pages update হলে প্রথম device-এ company email/password দিয়ে account তৈরি করুন। Email confirmation চালু থাকলে confirmation link-এ ফিরতে `https://lutfarbabu-ops.github.io/**` Supabase Auth-এর Redirect URLs-এ যোগ করুন।
4. সব device-এ একই company account দিয়ে sign in করুন। এভাবে business data online থাকবে এবং live updates অন্য device-এ আসবে।

Supabase Free plan $0, তবে এক সপ্তাহ inactivity হলে project pause হতে পারে এবং automatic database backups Free plan-এ নেই। নিয়মিত JSON backup রাখুন। এই project তৈরি ও configuration সম্পন্ন না করা পর্যন্ত app আগের মতো browser-local storage-এ চলবে।

