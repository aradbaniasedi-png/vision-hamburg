# VISION HAMBURG

Öffentliche Bewerbungsseite mit Supabase-Speicherung und geschütztem Admin-Dashboard.

## Einmalige Supabase-Einrichtung

1. Öffne dein Supabase-Projekt und gehe zu **SQL Editor → New query**.
2. Kopiere den Inhalt von [`supabase/setup.sql`](supabase/setup.sql) hinein und führe ihn aus. Die Regel schaltet nur die UID deines Admin-Kontos für das Lesen und Ändern der Bewerbungen frei.
3. Unter **Authentication → Providers → Email** deaktiviere **Allow new users to sign up**. Das Admin-Konto bleibt anmeldbar; Bewerber senden weiterhin ohne Konto über das Formular.

Die Website verwendet ausschließlich die öffentliche Project URL und den Publishable Key. Niemals einen `sb_secret_...`- oder `service_role`-Schlüssel in Website-Dateien eintragen.

## GitHub Pages

Öffne **Settings → Pages**, wähle als Quelle **GitHub Actions** und speichere. Der Workflow in `.github/workflows/pages.yml` veröffentlicht `site/` bei jedem Push auf `main`. Die erste Veröffentlichung kann einige Minuten dauern. Die Adresse lautet `https://aradbaniasedi-png.github.io/vision-hamburg/`.

## Dashboard

Auf der Website **Dashboard** wählen und dich mit der E-Mail und dem Passwort des Supabase-Admin-Kontos anmelden. Die Kontonummer/UID ist im SQL-Setup hinterlegt; kein Passwort wird im Repository gespeichert.
