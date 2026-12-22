QUIZLAB — GitHub / Netlify ინსტრუქცია

ფაილები:
- index.html — საიტის გვერდები
- style.css — დიზაინი
- app.js — ქვიზების ფუნქციები
- config.js — Supabase კავშირი
- schema.sql — მონაცემთა ბაზის ცხრილები და უფლებები
- server.js და package.json — სურვილისამებრ Node.js სერვერი

1) Supabase
- გახსენი შენი Supabase პროექტი.
- SQL Editor -> New query.
- schema.sql-ის მთელი შიგთავსი ჩასვი და დააჭირე Run.
  თუ უკვე გაქვს იგივე სახელის ცხრილები სხვა სვეტებით, ჯერ მათი სტრუქტურა შეადარე; ამ SQL-ს არსებული ცხრილების სვეტები ავტომატურად არ გადააკეთებს.

2) Supabase გასაღებები
- Project Settings -> API (ან Data API / API Keys).
- დააკოპირე Project URL და anon/public ან publishable key.
- გახსენი config.js და ჩაანაცვლე ორი placeholder.
- აქ არასოდეს ჩასვა service_role ან secret key.

3) GitHub
- შექმენი ახალი repository, მაგალითად quizlab.
- ატვირთე ამ საქაღალდის ყველა ფაილი repository-ის მთავარ (root) საქაღალდეში.
- config.js-იც უნდა აიტვირთოს, რადგან ბრაუზერს სჭირდება საჯარო anon/publishable key.

4) Netlify
- Netlify -> Add new site -> Import an existing project.
- აირჩიე GitHub repository.
- Build command დატოვე ცარიელი.
- Publish directory მიუთითე .
- Deploy site.

5) მასწავლებელი
- საიტზე გახსენი „მასწავლებელი“.
- შექმენი ანგარიში ელფოსტით და პაროლით.
- Supabase Auth-ში საჭიროებისამებრ დაადასტურე ელფოსტა.
- შექმენი ქვიზი — გამოქვეყნებული ქვიზი გამოჩნდება ყველასთვის.

შენიშვნა:
- GitHub Pages / Netlify სტატიკური ჰოსტინგისთვის server.js არ ეშვება და არ სჭირდება.
- server.js შედის პროექტში იმ შემთხვევისთვის, თუ მომავალში Node.js ჰოსტინგს გამოიყენებ.
- ეს პროექტი იყენებს Supabase-ს პირდაპირ ბრაუზერიდან; უსაფრთხოება ეფუძნება anon key-სა და RLS პოლიტიკებს.
