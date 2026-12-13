# HealthCost Analytics

TP final del Bootcamp Data & Cloud de Devlights.

Uso el dataset de Synthea (historias clinicas simuladas). Con un ETL en Python cargo la base transaccional en el schema `public`, despues armo un modelo estrella en `analytics` y lo muestro en un dashboard de Metabase. Todo queda desplegado en AWS (S3, RDS y EC2).

## Que hay

| Carpeta | Que tiene |
|---|---|
| `notebooks/01_etl.ipynb` | lee los csv de Synthea, los limpia y los carga en `public` |
| `sql/01_public.sql` | tablas de `public` (lo corre el notebook) |
| `sql/02_analytics.sql` | modelo estrella en el schema `analytics` |
| `sql/03_validaciones.sql` | controles de que los totales cierran |
| `sql/04_prediccion.sql` | regresion lineal y alerta para 2020 |
| `metabase/crear_dashboard.py` | arma el dashboard de 5 pestañas con la API de Metabase |
| `docs/` | informe (puntos a al e) y diagrama |

## Correrlo en local

1. Copiar `.env.sample` a `.env` y completar las contraseñas. Si el 5432 esta ocupado, cambiar `POSTGRES_PORT`.
2. Bajar la muestra de Synthea (abril 2020) y dejar los csv en `raw_data/`:
   https://synthetichealth.github.io/synthea-sample-data/downloads/synthea_sample_data_csv_apr2020.zip
3. `pip install -r requirements.txt`
4. `docker compose up -d`
5. Correr el notebook `notebooks/01_etl.ipynb`.
6. Correr `sql/02_analytics.sql`, `sql/03_validaciones.sql` y `sql/04_prediccion.sql`.
7. `python metabase/crear_dashboard.py`

El `.env` y `raw_data/` no se suben.

## Despliegue en AWS

| Servicio | Para que |
|---|---|
| S3 | bucket privado con los csv (`raw/` y `clean/`) y el dump de la base (`dump/`) |
| RDS | Postgres 16 con `public` y `analytics` |
| EC2 | t3.small con Amazon Linux 2023, corre pgAdmin y Metabase con Docker |
| IAM | rol de la EC2 que solo puede leer el bucket |
| Security Groups | EC2: 4000 (Metabase) y 8080 (pgAdmin) abiertos, 22 solo desde mi ip. RDS: 5432 solo desde la EC2 y mi ip |

Pasos:

1. Saque el dump de la base local con `pg_dump -Fc -n public -n analytics` y lo subi a S3 junto con los csv.
2. Cree la EC2 con `aws/instalar_ec2.sh` como user data (instala git, docker, compose y el cliente de postgres, y clona el repo).
3. En la EC2 copie `.env.sample` a `.env` con contraseñas nuevas, y agregue `DB_HOST` (endpoint de RDS) y `S3_BUCKET`.
4. `docker compose -f docker-compose.aws.yml up -d`
5. `bash aws/cargar_rds.sh` (baja el dump de S3 y lo restaura en RDS)
6. `python3 metabase/crear_dashboard.py`

El link y los usuarios del dashboard estan en la entrega de Academy.
