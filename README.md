# SAAD ENGINEERING Service Desk

SAAD ENGINEERING-এর Main Department-এ quotation, invoice, delivery challan, purchase / stock in এবং stock report আছে। Service Desk-এ customer, generator, service job ও spare parts পরিচালনা করা যায়।

## ব্যবহার

- `Customers`-এ গ্রাহক যোগ করুন।
- `Generators`-এ generator-এর brand, model, capacity ও serial যোগ করুন।
- `Service jobs`-এ breakdown বা maintenance call নথিভুক্ত করুন এবং status/technician আপডেট করুন।
- `Parts & stock`-এ spare part-এর quantity ও minimum level রাখুন।
- `Invoices` থেকে service, labour, parts ও discount দিয়ে invoice বানিয়ে print করুন।
- `Quotation` তৈরি, status update, print অথবা invoice-এ convert করুন।
- `Delivery Challan` দিয়ে customer delivery নথিভুক্ত ও print করুন।
- `Purchase (Stock In)`-এ supplier থেকে পাওয়া item যোগ করুন; এতে parts stock নিজে থেকে বাড়বে।
- `Stock Report`-এ বর্তমান quantity, stock value ও restock প্রয়োজন দেখুন।
- `Settings & backup` থেকে JSON backup download বা restore করুন।

## Online database setup (Supabase)

Online sync চালু করতে একটি free Supabase project দরকার:

1. Supabase project-এর SQL Editor-এ `supabase-setup.sql` একবার run করুন। এতে authenticated account-প্রতি private data row এবং Row Level Security তৈরি হয়।
2. Supabase project URL ও **publishable key** `supabase-config.js`-এ বসান। `service_role` বা secret key কখনো browser code-এ দেবেন না।
3. GitHub Pages update হলে প্রথম device-এ company email/password দিয়ে account তৈরি করুন। Email confirmation চালু থাকলে confirmation link-এ ফিরতে `https://lutfarbabu-ops.github.io/**` Supabase Auth-এর Redirect URLs-এ যোগ করুন।
4. সব device-এ একই company account দিয়ে sign in করুন। এভাবে service desk data online থাকবে এবং live updates অন্য device-এ আসবে।

Supabase Free plan $0, তবে এক সপ্তাহ inactivity হলে project pause হতে পারে এবং automatic database backups Free plan-এ নেই। নিয়মিত JSON backup রাখুন। এই project তৈরি ও configuration সম্পন্ন না করা পর্যন্ত app আগের মতো browser-local storage-এ চলবে।
