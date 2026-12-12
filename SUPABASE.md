# Synchronisation Supabase

La page utilise Supabase Auth pour les comptes et Postgres avec Row Level Security (RLS) pour isoler les données de chaque compte. Seuls l'URL du projet et sa clé publique `anon`/publishable sont utilisés dans le navigateur. Ne placez jamais la clé `service_role` dans ce dépôt.

## Mise en service

1. Créez un projet Supabase et gardez son mot de passe de base de données en lieu sûr.
2. Dans **SQL Editor**, exécutez `supabase/schema.sql`.
3. Dans les paramètres API du projet, copiez l'URL du projet et sa clé publique (`anon` ou publishable) dans `supabase-config.js`.
4. Dans **Authentication > URL Configuration**, ajoutez `https://ndescloux.github.io/pointage/` aux URL autorisées. Activez le fournisseur Email.
5. Publiez `supabase-config.js` sur GitHub Pages. Ces deux valeurs sont publiques par conception ; la sécurité repose sur les politiques RLS du schéma.
6. Ouvrez la page sur l'appareil qui contient les saisies locales les plus complètes, créez un compte, puis confirmez l'adresse e-mail si Supabase le demande. Ce premier compte transfère les données locales vers Supabase.
7. Connectez-vous avec le même compte sur les autres appareils. Ils chargeront les données du cloud. Si un appareil contient déjà des données locales, celles-ci sont sauvegardées localement avant que les données du cloud ne les remplacent.

Les ajouts et modifications sont synchronisés dès l'enregistrement. Les changements effectués sur un autre appareil sont reçus en direct lorsque la publication Realtime de Supabase est activée par le schéma.
