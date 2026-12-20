# Database

Schéma de persistance, migrations versionnées et documentation des données.

SQLite est la cible initiale. Garder une couche d'accès isolée pour faciliter une migration ultérieure vers MySQL. Ne jamais committer une base réelle contenant des données personnelles.
