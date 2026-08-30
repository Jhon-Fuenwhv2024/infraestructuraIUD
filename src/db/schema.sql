-- Esquema MySQL para la etapa de ingesta EA1
-- Fuente: Open Brewery DB (https://api.openbrewerydb.org/v1/breweries)
-- Motor: MySQL 8 (XAMPP en entorno local del estudiante / servicio en GitHub Actions)

CREATE DATABASE IF NOT EXISTS ea1_ingestion
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE ea1_ingestion;

CREATE TABLE IF NOT EXISTS breweries (
    id              VARCHAR(64)  NOT NULL,
    name            VARCHAR(255) NULL,
    brewery_type    VARCHAR(64)  NULL,
    address_1       VARCHAR(255) NULL,
    address_2       VARCHAR(255) NULL,
    address_3       VARCHAR(255) NULL,
    city            VARCHAR(128) NULL,
    state_province  VARCHAR(128) NULL,
    postal_code     VARCHAR(32)  NULL,
    country         VARCHAR(128) NULL,
    longitude       DOUBLE       NULL,
    latitude        DOUBLE       NULL,
    phone           VARCHAR(64)  NULL,
    website_url     VARCHAR(512) NULL,
    state           VARCHAR(128) NULL,
    street          VARCHAR(255) NULL,
    ingested_at     TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
                                 ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
