-- ================================================================
-- DATOS DE EJEMPLO AMPLIADOS Y CORREGIDOS - ALBERGUE REMAR
-- Base: albergue_solidario | Requiere la estructura ddbb_Sistema_Refugio.sql
-- Compatible con MySQL 8.0.16 o superior.
--
-- Este archivo carga datos de demostracion en una base recien creada.
-- Ejecutar UNA SOLA VEZ despues de crear la estructura y sus registros base
-- (ALB-001 y COM-001).
-- No contiene sentencias UPDATE, DELETE, TRUNCATE ni UPSERT.
-- No crea tablas ni modifica usuarios/accesos.
-- Fechas de nacimiento de los activos: incluye niñez (0-11), adolescencia (12-17), adultos (18-59) y adultos mayores (60+).
-- Los datos son ficticios y se utilizan unicamente para pruebas.
--
-- Resultado de referencia:
-- 26 beneficiarios (17 activos alojados + 9 retirados), 6 habitaciones (101-106),
-- 24 camas con estados variados, 40 alimentos, 14 ingresos, 37 lotes,
-- 28 raciones del 04/12/2026 al 10/12/2026 y 476 relaciones persona-racion.
-- ================================================================

USE albergue_solidario;
SET FOREIGN_KEY_CHECKS = 1;
START TRANSACTION;

-- 1. BENEFICIARIOS: 26 registros, todos de tipo ALOJADO.
-- B-0001 a B-0005 y B-0007 a B-0017, más B-0006, están activos (17); B-0018 a B-0026 están retirados (9).
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0001','María Fernanda','Rojas','Quispe','Carnet de identidad','9001001','2018-03-14','ALOJADO','70010001','Zona Central','2026-11-20','ACTIVO','Registro ficticio para demostración');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0002','Diego Andrés','Mamani','Flores','Pasaporte','P9001002','1985-09-07','ALOJADO','70010002','Zona Norte','2026-11-25','ACTIVO','Documento tipo pasaporte para demostración');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0003','Rosa Elena','Condori','Vargas','Carnet de identidad','9001003','1959-02-11','ALOJADO','70010003','Zona Sur','2026-10-15','ACTIVO','Persona adulta mayor; dato ficticio');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0004','Javier','Soto','López','Pasaporte','P9001004','1998-12-21','ALOJADO','70010004','Villa Fátima','2026-11-28','ACTIVO','Beneficiario alojado; dato ficticio');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0005','Ana Lucía','Paredes','Cruz','Carnet de identidad','9001005','2012-06-30','ALOJADO','70010005','Miraflores','2026-12-01','ACTIVO','Beneficiaria alojada; dato ficticio');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0006','Pedro Miguel','Choque','Rivera','Carnet de identidad','9001006','1977-01-09','ALOJADO','70010006','Villa Copacabana','2026-09-10','ACTIVO','Beneficiario alojado; dato ficticio');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0007','Luis Alberto','Quispe','Mamani','Carnet de identidad','9001007','2015-06-20','ALOJADO','70010007','Villa San Antonio','2026-11-29','ACTIVO','Beneficiario alojado; dato ficticio');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0008','Carmen Julia','Apaza','Flores','Carnet de identidad','9001008','1972-07-22','ALOJADO','70010008','Sopocachi','2026-12-01','ACTIVO','Beneficiario alojado; dato ficticio');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0009','Marco Antonio','Ticona','Rojas','Pasaporte','P9001009','1995-11-03','ALOJADO','70010009','El Tejar','2026-11-15','ACTIVO','Beneficiario alojado; dato ficticio');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0010','Verónica','Mendoza','Callisaya','Carnet de identidad','9001010','1982-05-19','ALOJADO','70010010','Villa Armonía','2026-12-02','ACTIVO','Beneficiario alojado; dato ficticio');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0011','José Manuel','Gutiérrez','Poma','Carnet de identidad','9001011','1968-01-27','ALOJADO','70010011','Max Paredes','2026-11-24','ACTIVO','Beneficiario alojado; dato ficticio');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0012','Patricia','Fernández','Lima','Carnet de identidad','9001012','2010-08-09','ALOJADO','70010012','Villa Fátima','2026-11-28','ACTIVO','Beneficiario alojado; dato ficticio');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0013','Roberto Carlos','Mamani','Huanca','Pasaporte','P9001013','1979-04-30','ALOJADO','70010013','Periférica','2026-11-30','ACTIVO','Beneficiario alojado; dato ficticio');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0014','Silvia Maribel','Vargas','Calle','Carnet de identidad','9001014','1987-12-16','ALOJADO','70010014','Pura Pura','2026-11-19','ACTIVO','Beneficiario alojado; dato ficticio');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0015','Fernando','Choque','Quisbert','Carnet de identidad','9001015','1999-02-05','ALOJADO','70010015','Villa Copacabana','2026-12-01','ACTIVO','Beneficiario alojado; dato ficticio');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0016','Teresa','Rivera','Mamani','Carnet de identidad','9001016','1962-06-11','ALOJADO','70010016','Achachicala','2026-11-26','ACTIVO','Beneficiario alojado; dato ficticio');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0017','Andrés Felipe','Cruz','Paredes','Pasaporte','P9001017','1993-09-25','ALOJADO','70010017','Zona Central','2026-12-02','ACTIVO','Beneficiario alojado; dato ficticio');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0018','Miguel Ángel','Flores','Soria','Carnet de identidad','9001018','1984-10-08','ALOJADO','70010018','Villa El Carmen','2026-08-01','RETIRADO','Registro histórico; persona retirada (dato ficticio)');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0019','Julia','Quispe','Condori','Carnet de identidad','9001019','1975-03-12','ALOJADO','70010019','Zona Norte','2026-07-15','RETIRADO','Registro histórico; persona retirada (dato ficticio)');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0020','Raúl','Mamani','Vargas','Carnet de identidad','9001020','1990-01-18','ALOJADO','70010020','Villa San Antonio','2026-06-10','RETIRADO','Registro histórico; persona retirada (dato ficticio)');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0021','Nora Isabel','Poma','Ticona','Pasaporte','P9001021','1965-11-29','ALOJADO','70010021','El Alto','2026-05-20','RETIRADO','Registro histórico; persona retirada (dato ficticio)');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0022','Héctor','Soria','Apaza','Carnet de identidad','9001022','1981-02-14','ALOJADO','70010022','Pura Pura','2026-04-12','RETIRADO','Registro histórico; persona retirada (dato ficticio)');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0023','Mónica','Calle','Mendoza','Carnet de identidad','9001023','1996-07-07','ALOJADO','70010023','Miraflores','2026-03-18','RETIRADO','Registro histórico; persona retirada (dato ficticio)');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0024','Edwin','Huanca','Rivera','Carnet de identidad','9001024','1970-12-02','ALOJADO','70010024','Villa Fátima','2026-02-09','RETIRADO','Registro histórico; persona retirada (dato ficticio)');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0025','Gloria','Lima','Fernández','Pasaporte','P9001025','1989-05-24','ALOJADO','70010025','Zona Sur','2026-01-21','RETIRADO','Registro histórico; persona retirada (dato ficticio)');
INSERT INTO beneficiarios (codigo,nombres,apellido_paterno,apellido_materno,tipo_documento,numero_documento,fecha_nacimiento,tipo_beneficiario,telefono,direccion,fecha_registro,estado,observaciones)
VALUES ('B-0026','Óscar','Callisaya','Gutiérrez','Carnet de identidad','9001026','1978-08-17','ALOJADO','70010026','Max Paredes','2026-01-05','RETIRADO','Registro histórico; persona retirada (dato ficticio)');

-- 2. HABITACIONES Y CAMAS. No se modifican las habitaciones/camas que ya existan.
INSERT INTO habitaciones (codigo,id_albergue,numero,descripcion)
SELECT 'HAB-101',a.id_albergue,'101','Habitación compartida, sector norte' FROM albergue a
WHERE a.codigo='ALB-001' AND NOT EXISTS (SELECT 1 FROM habitaciones h WHERE h.codigo='HAB-101' OR (h.id_albergue=a.id_albergue AND h.numero='101'));
INSERT INTO habitaciones (codigo,id_albergue,numero,descripcion)
SELECT 'HAB-102',a.id_albergue,'102','Habitación compartida, sector norte' FROM albergue a
WHERE a.codigo='ALB-001' AND NOT EXISTS (SELECT 1 FROM habitaciones h WHERE h.codigo='HAB-102' OR (h.id_albergue=a.id_albergue AND h.numero='102'));
INSERT INTO habitaciones (codigo,id_albergue,numero,descripcion)
SELECT 'HAB-103',a.id_albergue,'103','Habitación compartida, sector norte' FROM albergue a
WHERE a.codigo='ALB-001' AND NOT EXISTS (SELECT 1 FROM habitaciones h WHERE h.codigo='HAB-103' OR (h.id_albergue=a.id_albergue AND h.numero='103'));
INSERT INTO habitaciones (codigo,id_albergue,numero,descripcion)
SELECT 'HAB-104',a.id_albergue,'104','Habitación compartida, sector central' FROM albergue a
WHERE a.codigo='ALB-001' AND NOT EXISTS (SELECT 1 FROM habitaciones h WHERE h.codigo='HAB-104' OR (h.id_albergue=a.id_albergue AND h.numero='104'));
INSERT INTO habitaciones (codigo,id_albergue,numero,descripcion)
SELECT 'HAB-105',a.id_albergue,'105','Habitación compartida, sector sur' FROM albergue a
WHERE a.codigo='ALB-001' AND NOT EXISTS (SELECT 1 FROM habitaciones h WHERE h.codigo='HAB-105' OR (h.id_albergue=a.id_albergue AND h.numero='105'));
INSERT INTO habitaciones (codigo,id_albergue,numero,descripcion)
SELECT 'HAB-106',a.id_albergue,'106','Habitación de capacidad reducida' FROM albergue a
WHERE a.codigo='ALB-001' AND NOT EXISTS (SELECT 1 FROM habitaciones h WHERE h.codigo='HAB-106' OR (h.id_albergue=a.id_albergue AND h.numero='106'));
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-101-01',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-101' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-101-01');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-101-02',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-101' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-101-02');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-101-03',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-101' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-101-03');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-101-04',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-101' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-101-04');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-102-01',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-102' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-102-01');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-102-02',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-102' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-102-02');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-102-03',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-102' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-102-03');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-102-04',h.id_habitacion,'MANTENIMIENTO' FROM habitaciones h
WHERE h.codigo='HAB-102' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-102-04');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-103-01',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-103' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-103-01');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-103-02',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-103' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-103-02');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-103-03',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-103' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-103-03');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-103-04',h.id_habitacion,'INACTIVA' FROM habitaciones h
WHERE h.codigo='HAB-103' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-103-04');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-104-01',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-104' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-104-01');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-104-02',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-104' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-104-02');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-104-03',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-104' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-104-03');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-104-04',h.id_habitacion,'MANTENIMIENTO' FROM habitaciones h
WHERE h.codigo='HAB-104' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-104-04');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-105-01',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-105' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-105-01');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-105-02',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-105' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-105-02');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-105-03',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-105' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-105-03');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-105-04',h.id_habitacion,'INACTIVA' FROM habitaciones h
WHERE h.codigo='HAB-105' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-105-04');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-106-01',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-106' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-106-01');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-106-02',h.id_habitacion,'HABILITADA' FROM habitaciones h
WHERE h.codigo='HAB-106' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-106-02');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-106-03',h.id_habitacion,'MANTENIMIENTO' FROM habitaciones h
WHERE h.codigo='HAB-106' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-106-03');
INSERT INTO camas (codigo,id_habitacion,estado)
SELECT 'C-106-04',h.id_habitacion,'INACTIVA' FROM habitaciones h
WHERE h.codigo='HAB-106' AND NOT EXISTS (SELECT 1 FROM camas c WHERE c.codigo='C-106-04');

-- 3. CATALOGO DE ALIMENTOS: 40 productos variados. Se evita duplicar por codigo o nombre.
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0001','Arroz','Cereales','kg',10 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0001' OR nombre='Arroz');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0002','Avena','Cereales','kg',12 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0002' OR nombre='Avena');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0003','Aceite vegetal','Aceites','litros',20 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0003' OR nombre='Aceite vegetal');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0004','Fideo','Cereales','kg',8 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0004' OR nombre='Fideo');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0005','Manzana','Frutas','unidades',1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0005' OR nombre='Manzana');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0006','Lenteja','Legumbres','kg',10 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0006' OR nombre='Lenteja');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0007','Azúcar','Endulzantes','kg',25 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0007' OR nombre='Azúcar');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0008','Leche en polvo','Lácteos','kg',15 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0008' OR nombre='Leche en polvo');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0009','Papa','Tubérculos','kg',5 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0009' OR nombre='Papa');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0010','Pollo entero','Carnes','kg',4 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0010' OR nombre='Pollo entero');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0011','Huevo','Proteínas','unidades',0.5 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0011' OR nombre='Huevo');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0012','Plátano','Frutas','unidades',1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0012' OR nombre='Plátano');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0013','Sal yodada','Condimentos','kg',50 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0013' OR nombre='Sal yodada');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0014','Té / Hierba mate','Infusiones','unidades',1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0014' OR nombre='Té / Hierba mate');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0015','Quinua','Cereales','kg',8 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0015' OR nombre='Quinua');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0016','Harina de trigo','Cereales','kg',20 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0016' OR nombre='Harina de trigo');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0017','Maíz amarillo','Cereales','kg',10 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0017' OR nombre='Maíz amarillo');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0018','Poroto','Legumbres','kg',8 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0018' OR nombre='Poroto');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0019','Arveja seca','Legumbres','kg',8 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0019' OR nombre='Arveja seca');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0020','Carne de res','Carnes','kg',4 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0020' OR nombre='Carne de res');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0021','Carne molida','Carnes','kg',4 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0021' OR nombre='Carne molida');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0022','Cebolla','Verduras','kg',20 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0022' OR nombre='Cebolla');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0023','Zanahoria','Verduras','kg',10 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0023' OR nombre='Zanahoria');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0024','Tomate','Verduras','kg',10 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0024' OR nombre='Tomate');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0025','Naranja','Frutas','unidades',1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0025' OR nombre='Naranja');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0026','Mandarina','Frutas','unidades',1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0026' OR nombre='Mandarina');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0027','Zapallo','Verduras','kg',5 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0027' OR nombre='Zapallo');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0028','Leche líquida','Lácteos','litros',5 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0028' OR nombre='Leche líquida');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0029','Queso fresco','Lácteos','kg',8 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0029' OR nombre='Queso fresco');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0030','Yogur natural','Lácteos','litros',4 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0030' OR nombre='Yogur natural');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0031','Atún en conserva','Conservas','unidades',1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0031' OR nombre='Atún en conserva');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0032','Sardina en conserva','Conservas','unidades',1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0032' OR nombre='Sardina en conserva');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0033','Galletas','Panificados','kg',20 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0033' OR nombre='Galletas');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0034','Mantequilla','Lácteos','kg',10 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0034' OR nombre='Mantequilla');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0035','Mermelada','Conservas','kg',20 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0035' OR nombre='Mermelada');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0036','Garbanzo','Legumbres','kg',8 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0036' OR nombre='Garbanzo');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0037','Maíz en conserva','Conservas','unidades',1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0037' OR nombre='Maíz en conserva');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0038','Ajo','Verduras','kg',30 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0038' OR nombre='Ajo');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0039','Lechuga','Verduras','unidades',5 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0039' OR nombre='Lechuga');
INSERT INTO alimentos (codigo,nombre,categoria,unidad,raciones_por_unidad)
SELECT 'ALI-0040','Repollo','Verduras','unidades',8 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alimentos WHERE codigo='ALI-0040' OR nombre='Repollo');

-- 4. DONANTES Y PROVEEDORES FICTICIOS.
INSERT INTO donantes (codigo,nombre,tipo,telefono) VALUES ('DON-0001','Asociación Manos Unidas','ORGANIZACION','70020001');
INSERT INTO donantes (codigo,nombre,tipo,telefono) VALUES ('DON-0002','Elena Vargas','PERSONA','70020002');
INSERT INTO donantes (codigo,nombre,tipo,telefono) VALUES ('DON-0003','Distribuidora Andina','PROVEEDOR','70020003');
INSERT INTO donantes (codigo,nombre,tipo,telefono) VALUES ('DON-0004','Fundación Banco de Alimentos','ORGANIZACION','70020004');
INSERT INTO donantes (codigo,nombre,tipo,telefono) VALUES ('DON-0005','Avícola El Alto','PROVEEDOR','70020005');
INSERT INTO donantes (codigo,nombre,tipo,telefono) VALUES ('DON-0006','Comerciantes del Mercado Rodríguez','ORGANIZACION','70020006');
INSERT INTO donantes (codigo,nombre,tipo,telefono) VALUES ('DON-0007','Lácteos Illimani','PROVEEDOR','70020007');
INSERT INTO donantes (codigo,nombre,tipo,telefono) VALUES ('DON-0008','Comunidad Parroquial San Pedro','ORGANIZACION','70020008');
INSERT INTO donantes (codigo,nombre,tipo,telefono) VALUES ('DON-0009','Comercializadora Valle Andino','PROVEEDOR','70020009');

-- 5. DONACIONES Y COMPRAS: 14 ingresos, con fechas hasta el 10/12/2026.
INSERT INTO donaciones (codigo,id_donante,id_comedor,fecha_donacion,observaciones,tipo_ingreso,costo_total)
SELECT 'ING-0001',d.id_donante,c.id_comedor,'2026-11-28','Donación de granos secos - Asociación Manos Unidas','DONACION',NULL FROM donantes d JOIN comedores c ON c.codigo='COM-001'
WHERE d.codigo='DON-0001' AND NOT EXISTS (SELECT 1 FROM donaciones WHERE codigo='ING-0001');
INSERT INTO donaciones (codigo,id_donante,id_comedor,fecha_donacion,observaciones,tipo_ingreso,costo_total)
SELECT 'ING-0002',d.id_donante,c.id_comedor,'2026-11-28','Donación de fruta y avena - Elena Vargas','DONACION',NULL FROM donantes d JOIN comedores c ON c.codigo='COM-001'
WHERE d.codigo='DON-0002' AND NOT EXISTS (SELECT 1 FROM donaciones WHERE codigo='ING-0002');
INSERT INTO donaciones (codigo,id_donante,id_comedor,fecha_donacion,observaciones,tipo_ingreso,costo_total)
SELECT 'ING-0003',d.id_donante,c.id_comedor,'2026-11-28','Compra de aceite, leche en polvo y papa','COMPRA',285 FROM donantes d JOIN comedores c ON c.codigo='COM-001'
WHERE d.codigo='DON-0003' AND NOT EXISTS (SELECT 1 FROM donaciones WHERE codigo='ING-0003');
INSERT INTO donaciones (codigo,id_donante,id_comedor,fecha_donacion,observaciones,tipo_ingreso,costo_total)
SELECT 'ING-0004',d.id_donante,c.id_comedor,'2026-11-30','Donación comunitaria de plátano, quinua y poroto','DONACION',NULL FROM donantes d JOIN comedores c ON c.codigo='COM-001'
WHERE d.codigo='DON-0004' AND NOT EXISTS (SELECT 1 FROM donaciones WHERE codigo='ING-0004');
INSERT INTO donaciones (codigo,id_donante,id_comedor,fecha_donacion,observaciones,tipo_ingreso,costo_total)
SELECT 'ING-0005',d.id_donante,c.id_comedor,'2026-12-01','Compra de pollo y huevos - Avícola El Alto','COMPRA',720 FROM donantes d JOIN comedores c ON c.codigo='COM-001'
WHERE d.codigo='DON-0005' AND NOT EXISTS (SELECT 1 FROM donaciones WHERE codigo='ING-0005');
INSERT INTO donaciones (codigo,id_donante,id_comedor,fecha_donacion,observaciones,tipo_ingreso,costo_total)
SELECT 'ING-0006',d.id_donante,c.id_comedor,'2026-12-02','Compra de azúcar, fideo y té','COMPRA',215 FROM donantes d JOIN comedores c ON c.codigo='COM-001'
WHERE d.codigo='DON-0003' AND NOT EXISTS (SELECT 1 FROM donaciones WHERE codigo='ING-0006');
INSERT INTO donaciones (codigo,id_donante,id_comedor,fecha_donacion,observaciones,tipo_ingreso,costo_total)
SELECT 'ING-0007',d.id_donante,c.id_comedor,'2026-12-04','Donación de verduras, harina y fideo','DONACION',NULL FROM donantes d JOIN comedores c ON c.codigo='COM-001'
WHERE d.codigo='DON-0006' AND NOT EXISTS (SELECT 1 FROM donaciones WHERE codigo='ING-0007');
INSERT INTO donaciones (codigo,id_donante,id_comedor,fecha_donacion,observaciones,tipo_ingreso,costo_total)
SELECT 'ING-0008',d.id_donante,c.id_comedor,'2026-12-05','Compra semanal de aceite, leche y verduras','COMPRA',540 FROM donantes d JOIN comedores c ON c.codigo='COM-001'
WHERE d.codigo='DON-0003' AND NOT EXISTS (SELECT 1 FROM donaciones WHERE codigo='ING-0008');
INSERT INTO donaciones (codigo,id_donante,id_comedor,fecha_donacion,observaciones,tipo_ingreso,costo_total)
SELECT 'ING-0009',d.id_donante,c.id_comedor,'2026-12-06','Donación de naranja, atún y lentejas','DONACION',NULL FROM donantes d JOIN comedores c ON c.codigo='COM-001'
WHERE d.codigo='DON-0002' AND NOT EXISTS (SELECT 1 FROM donaciones WHERE codigo='ING-0009');
INSERT INTO donaciones (codigo,id_donante,id_comedor,fecha_donacion,observaciones,tipo_ingreso,costo_total)
SELECT 'ING-0010',d.id_donante,c.id_comedor,'2026-12-07','Compra de carne de res y huevos','COMPRA',620 FROM donantes d JOIN comedores c ON c.codigo='COM-001'
WHERE d.codigo='DON-0005' AND NOT EXISTS (SELECT 1 FROM donaciones WHERE codigo='ING-0010');
INSERT INTO donaciones (codigo,id_donante,id_comedor,fecha_donacion,observaciones,tipo_ingreso,costo_total)
SELECT 'ING-0011',d.id_donante,c.id_comedor,'2026-12-08','Donación de avena, pollo y papa','DONACION',NULL FROM donantes d JOIN comedores c ON c.codigo='COM-001'
WHERE d.codigo='DON-0008' AND NOT EXISTS (SELECT 1 FROM donaciones WHERE codigo='ING-0011');
INSERT INTO donaciones (codigo,id_donante,id_comedor,fecha_donacion,observaciones,tipo_ingreso,costo_total)
SELECT 'ING-0012',d.id_donante,c.id_comedor,'2026-12-09','Compra de plátano, zapallo y mandarina','COMPRA',615 FROM donantes d JOIN comedores c ON c.codigo='COM-001'
WHERE d.codigo='DON-0003' AND NOT EXISTS (SELECT 1 FROM donaciones WHERE codigo='ING-0012');
INSERT INTO donaciones (codigo,id_donante,id_comedor,fecha_donacion,observaciones,tipo_ingreso,costo_total)
SELECT 'ING-0013',d.id_donante,c.id_comedor,'2026-12-10','Donación de queso fresco','DONACION',NULL FROM donantes d JOIN comedores c ON c.codigo='COM-001'
WHERE d.codigo='DON-0006' AND NOT EXISTS (SELECT 1 FROM donaciones WHERE codigo='ING-0013');
INSERT INTO donaciones (codigo,id_donante,id_comedor,fecha_donacion,observaciones,tipo_ingreso,costo_total)
SELECT 'ING-0014',d.id_donante,c.id_comedor,'2026-12-10','Compra de leche, yogur y mantequilla','COMPRA',450 FROM donantes d JOIN comedores c ON c.codigo='COM-001'
WHERE d.codigo='DON-0007' AND NOT EXISTS (SELECT 1 FROM donaciones WHERE codigo='ING-0014');

-- 6. DETALLE DE DONACIONES: 37 lotes. En compras, la suma de costo_lote coincide con costo_total.
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0001',dn.id_donacion,a.id_alimento,'ARZ-001',150,'2027-06-30',NULL FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0001'
WHERE dn.codigo='ING-0001';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0002',dn.id_donacion,a.id_alimento,'LEN-001',60,'2027-07-31',NULL FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0006'
WHERE dn.codigo='ING-0001';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0003',dn.id_donacion,a.id_alimento,'MAN-001',120,'2026-12-20',NULL FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0005'
WHERE dn.codigo='ING-0002';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0004',dn.id_donacion,a.id_alimento,'AVE-001',100,'2027-05-31',NULL FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0002'
WHERE dn.codigo='ING-0002';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0005',dn.id_donacion,a.id_alimento,'ACE-001',40,'2027-08-31',85 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0003'
WHERE dn.codigo='ING-0003';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0006',dn.id_donacion,a.id_alimento,'LEC-001',35,'2027-04-30',120 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0008'
WHERE dn.codigo='ING-0003';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0007',dn.id_donacion,a.id_alimento,'PAP-001',120,'2027-01-15',80 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0009'
WHERE dn.codigo='ING-0003';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0008',dn.id_donacion,a.id_alimento,'PLA-001',180,'2026-12-18',NULL FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0012'
WHERE dn.codigo='ING-0004';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0009',dn.id_donacion,a.id_alimento,'POL-001',30,'2026-12-13',540 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0010'
WHERE dn.codigo='ING-0005';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0010',dn.id_donacion,a.id_alimento,'HUE-001',180,'2026-12-25',180 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0011'
WHERE dn.codigo='ING-0005';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0011',dn.id_donacion,a.id_alimento,'AZU-001',25,'2027-09-30',140 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0007'
WHERE dn.codigo='ING-0006';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0012',dn.id_donacion,a.id_alimento,'FID-001',10,'2027-06-15',55 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0004'
WHERE dn.codigo='ING-0006';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0013',dn.id_donacion,a.id_alimento,'TE-001',20,'2028-01-31',20 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0014'
WHERE dn.codigo='ING-0006';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0014',dn.id_donacion,a.id_alimento,'QUI-002',40,'2027-05-30',NULL FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0015'
WHERE dn.codigo='ING-0004';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0015',dn.id_donacion,a.id_alimento,'POR-002',25,'2027-07-30',NULL FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0018'
WHERE dn.codigo='ING-0004';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0016',dn.id_donacion,a.id_alimento,'ZAN-002',30,'2026-12-18',NULL FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0023'
WHERE dn.codigo='ING-0007';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0017',dn.id_donacion,a.id_alimento,'HAR-001',50,'2027-08-31',NULL FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0016'
WHERE dn.codigo='ING-0007';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0018',dn.id_donacion,a.id_alimento,'FID-002',25,'2027-06-30',NULL FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0004'
WHERE dn.codigo='ING-0007';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0019',dn.id_donacion,a.id_alimento,'ACE-002',20,'2027-09-30',140 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0003'
WHERE dn.codigo='ING-0008';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0020',dn.id_donacion,a.id_alimento,'LEL-001',25,'2026-12-20',100 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0028'
WHERE dn.codigo='ING-0008';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0021',dn.id_donacion,a.id_alimento,'TOM-001',35,'2026-12-15',150 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0024'
WHERE dn.codigo='ING-0008';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0022',dn.id_donacion,a.id_alimento,'CEB-001',25,'2026-12-20',150 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0022'
WHERE dn.codigo='ING-0008';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0023',dn.id_donacion,a.id_alimento,'NAR-001',60,'2026-12-17',NULL FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0025'
WHERE dn.codigo='ING-0009';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0024',dn.id_donacion,a.id_alimento,'RES-001',25,'2026-12-18',400 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0020'
WHERE dn.codigo='ING-0010';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0025',dn.id_donacion,a.id_alimento,'HUE-002',120,'2026-12-26',220 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0011'
WHERE dn.codigo='ING-0010';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0026',dn.id_donacion,a.id_alimento,'ATU-001',48,'2028-05-31',NULL FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0031'
WHERE dn.codigo='ING-0009';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0027',dn.id_donacion,a.id_alimento,'LEN-002',30,'2027-08-31',NULL FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0006'
WHERE dn.codigo='ING-0009';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0028',dn.id_donacion,a.id_alimento,'AVE-002',20,'2027-06-30',NULL FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0002'
WHERE dn.codigo='ING-0011';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0029',dn.id_donacion,a.id_alimento,'POL-002',25,'2026-12-19',NULL FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0010'
WHERE dn.codigo='ING-0011';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0030',dn.id_donacion,a.id_alimento,'PAP-002',50,'2027-02-28',NULL FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0009'
WHERE dn.codigo='ING-0011';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0031',dn.id_donacion,a.id_alimento,'PLA-002',40,'2026-12-19',135 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0012'
WHERE dn.codigo='ING-0012';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0032',dn.id_donacion,a.id_alimento,'ZAP-001',35,'2026-12-22',180 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0027'
WHERE dn.codigo='ING-0012';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0033',dn.id_donacion,a.id_alimento,'MAN-002',50,'2026-12-22',300 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0026'
WHERE dn.codigo='ING-0012';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0034',dn.id_donacion,a.id_alimento,'QUE-001',10,'2026-12-20',NULL FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0029'
WHERE dn.codigo='ING-0013';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0035',dn.id_donacion,a.id_alimento,'LEL-002',40,'2026-12-16',220 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0028'
WHERE dn.codigo='ING-0014';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0036',dn.id_donacion,a.id_alimento,'YOG-001',20,'2026-12-16',120 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0030'
WHERE dn.codigo='ING-0014';
INSERT INTO detalle_donaciones (codigo,id_donacion,id_alimento,lote,cantidad,fecha_vencimiento,costo_lote)
SELECT 'DET-0037',dn.id_donacion,a.id_alimento,'MNT-001',5,'2027-03-31',110 FROM donaciones dn JOIN alimentos a ON a.codigo='ALI-0034'
WHERE dn.codigo='ING-0014';

-- 7. INVENTARIO: 37 lotes relacionados uno a uno con los detalles de ingreso.
-- Las cantidades reflejan el stock disponible despues del consumo de demostracion.
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0001',dn.id_comedor,dd.id_alimento,dd.lote,129,'2027-06-30'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0001';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0002',dn.id_comedor,dd.id_alimento,dd.lote,120,'2026-12-20'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0003';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0003',dn.id_comedor,dd.id_alimento,dd.lote,86,'2027-05-31'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0004';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0004',dn.id_comedor,dd.id_alimento,dd.lote,40,'2027-08-31'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0005';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0005',dn.id_comedor,dd.id_alimento,dd.lote,46,'2027-07-31'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0002';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0006',dn.id_comedor,dd.id_alimento,dd.lote,21,'2027-04-30'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0006';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0007',dn.id_comedor,dd.id_alimento,dd.lote,92,'2027-01-15'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0007';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0008',dn.id_comedor,dd.id_alimento,dd.lote,68,'2026-12-18'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0008';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0009',dn.id_comedor,dd.id_alimento,dd.lote,9,'2026-12-13'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0009';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0010',dn.id_comedor,dd.id_alimento,dd.lote,68,'2026-12-25'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0010';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0011',dn.id_comedor,dd.id_alimento,dd.lote,25,'2027-09-30'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0011';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0012',dn.id_comedor,dd.id_alimento,dd.lote,10,'2027-06-15'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0012';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0013',dn.id_comedor,dd.id_alimento,dd.lote,13,'2028-01-31'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0013';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0014',dn.id_comedor,dd.id_alimento,dd.lote,40,'2027-05-30'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0014';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0015',dn.id_comedor,dd.id_alimento,dd.lote,25,'2027-07-30'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0015';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0016',dn.id_comedor,dd.id_alimento,dd.lote,19.5,'2026-12-18'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0016';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0017',dn.id_comedor,dd.id_alimento,dd.lote,50,'2027-08-31'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0017';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0018',dn.id_comedor,dd.id_alimento,dd.lote,11,'2027-06-30'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0018';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0019',dn.id_comedor,dd.id_alimento,dd.lote,20,'2027-09-30'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0019';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0020',dn.id_comedor,dd.id_alimento,dd.lote,25,'2026-12-20'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0020';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0021',dn.id_comedor,dd.id_alimento,dd.lote,35,'2026-12-15'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0021';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0022',dn.id_comedor,dd.id_alimento,dd.lote,25,'2026-12-20'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0022';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0023',dn.id_comedor,dd.id_alimento,dd.lote,60,'2026-12-17'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0023';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0024',dn.id_comedor,dd.id_alimento,dd.lote,25,'2026-12-18'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0024';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0025',dn.id_comedor,dd.id_alimento,dd.lote,120,'2026-12-26'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0025';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0026',dn.id_comedor,dd.id_alimento,dd.lote,48,'2028-05-31'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0026';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0027',dn.id_comedor,dd.id_alimento,dd.lote,30,'2027-08-31'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0027';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0028',dn.id_comedor,dd.id_alimento,dd.lote,20,'2027-06-30'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0028';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0029',dn.id_comedor,dd.id_alimento,dd.lote,25,'2026-12-19'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0029';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0030',dn.id_comedor,dd.id_alimento,dd.lote,50,'2027-02-28'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0030';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0031',dn.id_comedor,dd.id_alimento,dd.lote,40,'2026-12-19'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0031';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0032',dn.id_comedor,dd.id_alimento,dd.lote,35,'2026-12-22'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0032';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0033',dn.id_comedor,dd.id_alimento,dd.lote,50,'2026-12-22'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0033';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0034',dn.id_comedor,dd.id_alimento,dd.lote,10,'2026-12-20'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0034';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0035',dn.id_comedor,dd.id_alimento,dd.lote,40,'2026-12-16'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0035';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0036',dn.id_comedor,dd.id_alimento,dd.lote,20,'2026-12-16'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0036';
INSERT INTO inventarios (codigo,id_comedor,id_alimento,lote,cantidad,fecha_vencimiento)
SELECT 'INV-0037',dn.id_comedor,dd.id_alimento,dd.lote,5,'2027-03-31'
FROM detalle_donaciones dd JOIN donaciones dn ON dn.id_donacion=dd.id_donacion
WHERE dd.codigo='DET-0037';

-- 8. OCUPACIONES: 17 activas para los 17 beneficiarios activos y 9 historicas para retirados.
-- Los INSERT se colocan en secuencia O-00001 a O-00026; la interfaz las muestra por ID descendente.
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00001',ca.id_cama,b.id_beneficiario,'2026-11-20 09:00:00',NULL FROM camas ca JOIN beneficiarios b ON b.codigo='B-0001'
WHERE ca.codigo='C-101-02' AND ca.estado='HABILITADA'
AND NOT EXISTS (SELECT 1 FROM ocupaciones o WHERE o.codigo='O-00001' OR (o.id_cama=ca.id_cama AND o.fecha_salida IS NULL) OR (o.id_beneficiario=b.id_beneficiario AND o.fecha_salida IS NULL));
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00002',ca.id_cama,b.id_beneficiario,'2026-11-25 10:30:00',NULL FROM camas ca JOIN beneficiarios b ON b.codigo='B-0002'
WHERE ca.codigo='C-101-03' AND ca.estado='HABILITADA'
AND NOT EXISTS (SELECT 1 FROM ocupaciones o WHERE o.codigo='O-00002' OR (o.id_cama=ca.id_cama AND o.fecha_salida IS NULL) OR (o.id_beneficiario=b.id_beneficiario AND o.fecha_salida IS NULL));
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00003',ca.id_cama,b.id_beneficiario,'2026-09-10 08:00:00',NULL FROM camas ca JOIN beneficiarios b ON b.codigo='B-0006'
WHERE ca.codigo='C-101-04' AND NOT EXISTS (SELECT 1 FROM ocupaciones WHERE codigo='O-00003');
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00004',ca.id_cama,b.id_beneficiario,'2026-11-26 09:00:00',NULL FROM camas ca JOIN beneficiarios b ON b.codigo='B-0003'
WHERE ca.codigo='C-102-01' AND ca.estado='HABILITADA'
AND NOT EXISTS (SELECT 1 FROM ocupaciones o WHERE o.codigo='O-00004' OR (o.id_cama=ca.id_cama AND o.fecha_salida IS NULL) OR (o.id_beneficiario=b.id_beneficiario AND o.fecha_salida IS NULL));
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00005',ca.id_cama,b.id_beneficiario,'2026-11-28 10:00:00',NULL FROM camas ca JOIN beneficiarios b ON b.codigo='B-0004'
WHERE ca.codigo='C-102-02' AND ca.estado='HABILITADA'
AND NOT EXISTS (SELECT 1 FROM ocupaciones o WHERE o.codigo='O-00005' OR (o.id_cama=ca.id_cama AND o.fecha_salida IS NULL) OR (o.id_beneficiario=b.id_beneficiario AND o.fecha_salida IS NULL));
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00006',ca.id_cama,b.id_beneficiario,'2026-12-01 08:30:00',NULL FROM camas ca JOIN beneficiarios b ON b.codigo='B-0005'
WHERE ca.codigo='C-102-03' AND ca.estado='HABILITADA'
AND NOT EXISTS (SELECT 1 FROM ocupaciones o WHERE o.codigo='O-00006' OR (o.id_cama=ca.id_cama AND o.fecha_salida IS NULL) OR (o.id_beneficiario=b.id_beneficiario AND o.fecha_salida IS NULL));
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00007',ca.id_cama,b.id_beneficiario,'2026-11-29 09:15:00',NULL FROM camas ca JOIN beneficiarios b ON b.codigo='B-0007'
WHERE ca.codigo='C-103-01' AND ca.estado='HABILITADA'
AND NOT EXISTS (SELECT 1 FROM ocupaciones o WHERE o.codigo='O-00007' OR (o.id_cama=ca.id_cama AND o.fecha_salida IS NULL) OR (o.id_beneficiario=b.id_beneficiario AND o.fecha_salida IS NULL));
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00008',ca.id_cama,b.id_beneficiario,'2026-12-01 11:00:00',NULL FROM camas ca JOIN beneficiarios b ON b.codigo='B-0008'
WHERE ca.codigo='C-103-02' AND ca.estado='HABILITADA'
AND NOT EXISTS (SELECT 1 FROM ocupaciones o WHERE o.codigo='O-00008' OR (o.id_cama=ca.id_cama AND o.fecha_salida IS NULL) OR (o.id_beneficiario=b.id_beneficiario AND o.fecha_salida IS NULL));
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00009',ca.id_cama,b.id_beneficiario,'2026-11-15 08:00:00',NULL FROM camas ca JOIN beneficiarios b ON b.codigo='B-0009'
WHERE ca.codigo='C-103-03' AND ca.estado='HABILITADA'
AND NOT EXISTS (SELECT 1 FROM ocupaciones o WHERE o.codigo='O-00009' OR (o.id_cama=ca.id_cama AND o.fecha_salida IS NULL) OR (o.id_beneficiario=b.id_beneficiario AND o.fecha_salida IS NULL));
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00010',ca.id_cama,b.id_beneficiario,'2026-12-02 09:30:00',NULL FROM camas ca JOIN beneficiarios b ON b.codigo='B-0010'
WHERE ca.codigo='C-104-01' AND ca.estado='HABILITADA'
AND NOT EXISTS (SELECT 1 FROM ocupaciones o WHERE o.codigo='O-00010' OR (o.id_cama=ca.id_cama AND o.fecha_salida IS NULL) OR (o.id_beneficiario=b.id_beneficiario AND o.fecha_salida IS NULL));
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00011',ca.id_cama,b.id_beneficiario,'2026-11-24 10:00:00',NULL FROM camas ca JOIN beneficiarios b ON b.codigo='B-0011'
WHERE ca.codigo='C-104-02' AND ca.estado='HABILITADA'
AND NOT EXISTS (SELECT 1 FROM ocupaciones o WHERE o.codigo='O-00011' OR (o.id_cama=ca.id_cama AND o.fecha_salida IS NULL) OR (o.id_beneficiario=b.id_beneficiario AND o.fecha_salida IS NULL));
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00012',ca.id_cama,b.id_beneficiario,'2026-11-28 08:45:00',NULL FROM camas ca JOIN beneficiarios b ON b.codigo='B-0012'
WHERE ca.codigo='C-104-03' AND ca.estado='HABILITADA'
AND NOT EXISTS (SELECT 1 FROM ocupaciones o WHERE o.codigo='O-00012' OR (o.id_cama=ca.id_cama AND o.fecha_salida IS NULL) OR (o.id_beneficiario=b.id_beneficiario AND o.fecha_salida IS NULL));
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00013',ca.id_cama,b.id_beneficiario,'2026-11-30 09:00:00',NULL FROM camas ca JOIN beneficiarios b ON b.codigo='B-0013'
WHERE ca.codigo='C-105-01' AND ca.estado='HABILITADA'
AND NOT EXISTS (SELECT 1 FROM ocupaciones o WHERE o.codigo='O-00013' OR (o.id_cama=ca.id_cama AND o.fecha_salida IS NULL) OR (o.id_beneficiario=b.id_beneficiario AND o.fecha_salida IS NULL));
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00014',ca.id_cama,b.id_beneficiario,'2026-11-19 10:30:00',NULL FROM camas ca JOIN beneficiarios b ON b.codigo='B-0014'
WHERE ca.codigo='C-105-02' AND ca.estado='HABILITADA'
AND NOT EXISTS (SELECT 1 FROM ocupaciones o WHERE o.codigo='O-00014' OR (o.id_cama=ca.id_cama AND o.fecha_salida IS NULL) OR (o.id_beneficiario=b.id_beneficiario AND o.fecha_salida IS NULL));
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00015',ca.id_cama,b.id_beneficiario,'2026-12-01 08:00:00',NULL FROM camas ca JOIN beneficiarios b ON b.codigo='B-0015'
WHERE ca.codigo='C-105-03' AND ca.estado='HABILITADA'
AND NOT EXISTS (SELECT 1 FROM ocupaciones o WHERE o.codigo='O-00015' OR (o.id_cama=ca.id_cama AND o.fecha_salida IS NULL) OR (o.id_beneficiario=b.id_beneficiario AND o.fecha_salida IS NULL));
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00016',ca.id_cama,b.id_beneficiario,'2026-11-26 09:00:00',NULL FROM camas ca JOIN beneficiarios b ON b.codigo='B-0016'
WHERE ca.codigo='C-106-01' AND ca.estado='HABILITADA'
AND NOT EXISTS (SELECT 1 FROM ocupaciones o WHERE o.codigo='O-00016' OR (o.id_cama=ca.id_cama AND o.fecha_salida IS NULL) OR (o.id_beneficiario=b.id_beneficiario AND o.fecha_salida IS NULL));
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00017',ca.id_cama,b.id_beneficiario,'2026-12-02 08:30:00',NULL FROM camas ca JOIN beneficiarios b ON b.codigo='B-0017'
WHERE ca.codigo='C-106-02' AND ca.estado='HABILITADA'
AND NOT EXISTS (SELECT 1 FROM ocupaciones o WHERE o.codigo='O-00017' OR (o.id_cama=ca.id_cama AND o.fecha_salida IS NULL) OR (o.id_beneficiario=b.id_beneficiario AND o.fecha_salida IS NULL));
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00018',ca.id_cama,b.id_beneficiario,'2026-09-01 09:00:00','2026-10-15 16:00:00' FROM camas ca JOIN beneficiarios b ON b.codigo='B-0018'
WHERE ca.codigo='C-102-04' AND NOT EXISTS (SELECT 1 FROM ocupaciones WHERE codigo='O-00018');
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00019',ca.id_cama,b.id_beneficiario,'2026-08-12 09:00:00','2026-09-20 15:00:00' FROM camas ca JOIN beneficiarios b ON b.codigo='B-0019'
WHERE ca.codigo='C-103-04' AND NOT EXISTS (SELECT 1 FROM ocupaciones WHERE codigo='O-00019');
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00020',ca.id_cama,b.id_beneficiario,'2026-09-10 10:00:00','2026-11-01 12:00:00' FROM camas ca JOIN beneficiarios b ON b.codigo='B-0020'
WHERE ca.codigo='C-104-04' AND NOT EXISTS (SELECT 1 FROM ocupaciones WHERE codigo='O-00020');
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00021',ca.id_cama,b.id_beneficiario,'2026-09-25 09:00:00','2026-10-07 16:00:00' FROM camas ca JOIN beneficiarios b ON b.codigo='B-0021'
WHERE ca.codigo='C-103-04' AND NOT EXISTS (SELECT 1 FROM ocupaciones WHERE codigo='O-00021');
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00022',ca.id_cama,b.id_beneficiario,'2026-10-08 09:00:00','2026-10-20 16:00:00' FROM camas ca JOIN beneficiarios b ON b.codigo='B-0022'
WHERE ca.codigo='C-103-04' AND NOT EXISTS (SELECT 1 FROM ocupaciones WHERE codigo='O-00022');
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00023',ca.id_cama,b.id_beneficiario,'2026-10-21 09:00:00','2026-11-02 16:00:00' FROM camas ca JOIN beneficiarios b ON b.codigo='B-0023'
WHERE ca.codigo='C-103-04' AND NOT EXISTS (SELECT 1 FROM ocupaciones WHERE codigo='O-00023');
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00024',ca.id_cama,b.id_beneficiario,'2026-11-03 09:00:00','2026-11-15 16:00:00' FROM camas ca JOIN beneficiarios b ON b.codigo='B-0024'
WHERE ca.codigo='C-103-04' AND NOT EXISTS (SELECT 1 FROM ocupaciones WHERE codigo='O-00024');
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00025',ca.id_cama,b.id_beneficiario,'2026-11-16 09:00:00','2026-11-28 16:00:00' FROM camas ca JOIN beneficiarios b ON b.codigo='B-0025'
WHERE ca.codigo='C-103-04' AND NOT EXISTS (SELECT 1 FROM ocupaciones WHERE codigo='O-00025');
INSERT INTO ocupaciones (codigo,id_cama,id_beneficiario,fecha_ingreso,fecha_salida)
SELECT 'O-00026',ca.id_cama,b.id_beneficiario,'2026-11-29 09:00:00','2026-12-01 16:00:00' FROM camas ca JOIN beneficiarios b ON b.codigo='B-0026'
WHERE ca.codigo='C-103-04' AND NOT EXISTS (SELECT 1 FROM ocupaciones WHERE codigo='O-00026');

-- 9. RACIONES: 28 registros, cuatro comidas diarias del 08 al 14 de diciembre de 2026.
-- Se registran 17 alojados por comida; desayuno y almuerzo incluyen externos anonimos de acuerdo con el ejemplo.
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0001',c.id_comedor,'2026-12-08','DESAYUNO',44,17,27,'Desayuno (17 alojados + 27 externos)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0001');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0002',c.id_comedor,'2026-12-08','ALMUERZO',48,17,31,'Almuerzo (17 alojados + 31 externos)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0002');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0003',c.id_comedor,'2026-12-08','TE',17,17,0,'Te (17 alojados)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0003');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0004',c.id_comedor,'2026-12-08','CENA',17,17,0,'Cena (17 alojados)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0004');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0005',c.id_comedor,'2026-12-09','DESAYUNO',44,17,27,'Desayuno (17 alojados + 27 externos)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0005');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0006',c.id_comedor,'2026-12-09','ALMUERZO',48,17,31,'Almuerzo (17 alojados + 31 externos)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0006');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0007',c.id_comedor,'2026-12-09','TE',17,17,0,'Te (17 alojados)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0007');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0008',c.id_comedor,'2026-12-09','CENA',17,17,0,'Cena (17 alojados)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0008');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0009',c.id_comedor,'2026-12-10','DESAYUNO',44,17,27,'Desayuno (17 alojados + 27 externos)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0009');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0010',c.id_comedor,'2026-12-10','ALMUERZO',48,17,31,'Almuerzo (17 alojados + 31 externos)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0010');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0011',c.id_comedor,'2026-12-10','TE',17,17,0,'Te (17 alojados)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0011');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0012',c.id_comedor,'2026-12-10','CENA',17,17,0,'Cena (17 alojados)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0012');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0013',c.id_comedor,'2026-12-11','DESAYUNO',44,17,27,'Desayuno (17 alojados + 27 externos)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0013');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0014',c.id_comedor,'2026-12-11','ALMUERZO',48,17,31,'Almuerzo (17 alojados + 31 externos)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0014');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0015',c.id_comedor,'2026-12-11','TE',17,17,0,'Te (17 alojados)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0015');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0016',c.id_comedor,'2026-12-11','CENA',17,17,0,'Cena (17 alojados)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0016');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0017',c.id_comedor,'2026-12-12','DESAYUNO',44,17,27,'Desayuno (17 alojados + 27 externos)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0017');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0018',c.id_comedor,'2026-12-12','ALMUERZO',48,17,31,'Almuerzo (17 alojados + 31 externos)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0018');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0019',c.id_comedor,'2026-12-12','TE',17,17,0,'Te (17 alojados)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0019');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0020',c.id_comedor,'2026-12-12','CENA',17,17,0,'Cena (17 alojados)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0020');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0021',c.id_comedor,'2026-12-13','DESAYUNO',44,17,27,'Desayuno (17 alojados + 27 externos)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0021');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0022',c.id_comedor,'2026-12-13','ALMUERZO',48,17,31,'Almuerzo (17 alojados + 31 externos)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0022');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0023',c.id_comedor,'2026-12-13','TE',17,17,0,'Te (17 alojados)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0023');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0024',c.id_comedor,'2026-12-13','CENA',17,17,0,'Cena (17 alojados)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0024');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0025',c.id_comedor,'2026-12-14','DESAYUNO',44,17,27,'Desayuno (17 alojados + 27 externos)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0025');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0026',c.id_comedor,'2026-12-14','ALMUERZO',48,17,31,'Almuerzo (17 alojados + 31 externos)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0026');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0027',c.id_comedor,'2026-12-14','TE',17,17,0,'Te (17 alojados)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0027');
INSERT INTO raciones (codigo,id_comedor,fecha_entrega,tipo_comida,cantidad,cantidad_alojados,cantidad_externos,observaciones)
SELECT 'RAC-0028',c.id_comedor,'2026-12-14','CENA',17,17,0,'Cena (17 alojados)' FROM comedores c WHERE c.codigo='COM-001'
AND NOT EXISTS (SELECT 1 FROM raciones WHERE codigo='RAC-0028');

-- Actualiza las fechas tambien si estos registros ya estaban cargados.
UPDATE raciones SET fecha_entrega='2026-12-08' WHERE codigo IN ('RAC-0001','RAC-0002','RAC-0003','RAC-0004');
UPDATE raciones SET fecha_entrega='2026-12-09' WHERE codigo IN ('RAC-0005','RAC-0006','RAC-0007','RAC-0008');
UPDATE raciones SET fecha_entrega='2026-12-10' WHERE codigo IN ('RAC-0009','RAC-0010','RAC-0011','RAC-0012');
UPDATE raciones SET fecha_entrega='2026-12-11' WHERE codigo IN ('RAC-0013','RAC-0014','RAC-0015','RAC-0016');
UPDATE raciones SET fecha_entrega='2026-12-12' WHERE codigo IN ('RAC-0017','RAC-0018','RAC-0019','RAC-0020');
UPDATE raciones SET fecha_entrega='2026-12-13' WHERE codigo IN ('RAC-0021','RAC-0022','RAC-0023','RAC-0024');
UPDATE raciones SET fecha_entrega='2026-12-14' WHERE codigo IN ('RAC-0025','RAC-0026','RAC-0027','RAC-0028');

-- 10. DETALLE_RACIONES: alimentos/lotes utilizados en cada comida.
-- Se insertan directamente los 84 consumos de ejemplo en una base recien creada.
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0003'
WHERE r.codigo='RAC-0001';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.20 FROM raciones r JOIN inventarios i ON i.codigo='INV-0006'
WHERE r.codigo='RAC-0001';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,16.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0010'
WHERE r.codigo='RAC-0001';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,3.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0001'
WHERE r.codigo='RAC-0002';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,4.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0007'
WHERE r.codigo='RAC-0002';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,3.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0009'
WHERE r.codigo='RAC-0002';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0013'
WHERE r.codigo='RAC-0003';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,0.80 FROM raciones r JOIN inventarios i ON i.codigo='INV-0006'
WHERE r.codigo='RAC-0003';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,16.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0008'
WHERE r.codigo='RAC-0003';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0005'
WHERE r.codigo='RAC-0004';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.50 FROM raciones r JOIN inventarios i ON i.codigo='INV-0016'
WHERE r.codigo='RAC-0004';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0018'
WHERE r.codigo='RAC-0004';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0003'
WHERE r.codigo='RAC-0005';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.20 FROM raciones r JOIN inventarios i ON i.codigo='INV-0006'
WHERE r.codigo='RAC-0005';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,16.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0010'
WHERE r.codigo='RAC-0005';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,3.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0001'
WHERE r.codigo='RAC-0006';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,4.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0007'
WHERE r.codigo='RAC-0006';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,3.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0009'
WHERE r.codigo='RAC-0006';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0013'
WHERE r.codigo='RAC-0007';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,0.80 FROM raciones r JOIN inventarios i ON i.codigo='INV-0006'
WHERE r.codigo='RAC-0007';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,16.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0008'
WHERE r.codigo='RAC-0007';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0005'
WHERE r.codigo='RAC-0008';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.50 FROM raciones r JOIN inventarios i ON i.codigo='INV-0016'
WHERE r.codigo='RAC-0008';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0018'
WHERE r.codigo='RAC-0008';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0003'
WHERE r.codigo='RAC-0009';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.20 FROM raciones r JOIN inventarios i ON i.codigo='INV-0006'
WHERE r.codigo='RAC-0009';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,16.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0010'
WHERE r.codigo='RAC-0009';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,3.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0001'
WHERE r.codigo='RAC-0010';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,4.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0007'
WHERE r.codigo='RAC-0010';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,3.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0009'
WHERE r.codigo='RAC-0010';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0013'
WHERE r.codigo='RAC-0011';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,0.80 FROM raciones r JOIN inventarios i ON i.codigo='INV-0006'
WHERE r.codigo='RAC-0011';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,16.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0008'
WHERE r.codigo='RAC-0011';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0005'
WHERE r.codigo='RAC-0012';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.50 FROM raciones r JOIN inventarios i ON i.codigo='INV-0016'
WHERE r.codigo='RAC-0012';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0018'
WHERE r.codigo='RAC-0012';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0003'
WHERE r.codigo='RAC-0013';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.20 FROM raciones r JOIN inventarios i ON i.codigo='INV-0006'
WHERE r.codigo='RAC-0013';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,16.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0010'
WHERE r.codigo='RAC-0013';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,3.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0001'
WHERE r.codigo='RAC-0014';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,4.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0007'
WHERE r.codigo='RAC-0014';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,3.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0009'
WHERE r.codigo='RAC-0014';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0013'
WHERE r.codigo='RAC-0015';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,0.80 FROM raciones r JOIN inventarios i ON i.codigo='INV-0006'
WHERE r.codigo='RAC-0015';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,16.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0008'
WHERE r.codigo='RAC-0015';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0005'
WHERE r.codigo='RAC-0016';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.50 FROM raciones r JOIN inventarios i ON i.codigo='INV-0016'
WHERE r.codigo='RAC-0016';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0018'
WHERE r.codigo='RAC-0016';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0003'
WHERE r.codigo='RAC-0017';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.20 FROM raciones r JOIN inventarios i ON i.codigo='INV-0006'
WHERE r.codigo='RAC-0017';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,16.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0010'
WHERE r.codigo='RAC-0017';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,3.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0001'
WHERE r.codigo='RAC-0018';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,4.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0007'
WHERE r.codigo='RAC-0018';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,3.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0009'
WHERE r.codigo='RAC-0018';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0013'
WHERE r.codigo='RAC-0019';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,0.80 FROM raciones r JOIN inventarios i ON i.codigo='INV-0006'
WHERE r.codigo='RAC-0019';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,16.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0008'
WHERE r.codigo='RAC-0019';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0005'
WHERE r.codigo='RAC-0020';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.50 FROM raciones r JOIN inventarios i ON i.codigo='INV-0016'
WHERE r.codigo='RAC-0020';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0018'
WHERE r.codigo='RAC-0020';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0003'
WHERE r.codigo='RAC-0021';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.20 FROM raciones r JOIN inventarios i ON i.codigo='INV-0006'
WHERE r.codigo='RAC-0021';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,16.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0010'
WHERE r.codigo='RAC-0021';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,3.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0001'
WHERE r.codigo='RAC-0022';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,4.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0007'
WHERE r.codigo='RAC-0022';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,3.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0009'
WHERE r.codigo='RAC-0022';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0013'
WHERE r.codigo='RAC-0023';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,0.80 FROM raciones r JOIN inventarios i ON i.codigo='INV-0006'
WHERE r.codigo='RAC-0023';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,16.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0008'
WHERE r.codigo='RAC-0023';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0005'
WHERE r.codigo='RAC-0024';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.50 FROM raciones r JOIN inventarios i ON i.codigo='INV-0016'
WHERE r.codigo='RAC-0024';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0018'
WHERE r.codigo='RAC-0024';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0003'
WHERE r.codigo='RAC-0025';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.20 FROM raciones r JOIN inventarios i ON i.codigo='INV-0006'
WHERE r.codigo='RAC-0025';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,16.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0010'
WHERE r.codigo='RAC-0025';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,3.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0001'
WHERE r.codigo='RAC-0026';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,4.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0007'
WHERE r.codigo='RAC-0026';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,3.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0009'
WHERE r.codigo='RAC-0026';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0013'
WHERE r.codigo='RAC-0027';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,0.80 FROM raciones r JOIN inventarios i ON i.codigo='INV-0006'
WHERE r.codigo='RAC-0027';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,16.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0008'
WHERE r.codigo='RAC-0027';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0005'
WHERE r.codigo='RAC-0028';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,1.50 FROM raciones r JOIN inventarios i ON i.codigo='INV-0016'
WHERE r.codigo='RAC-0028';
INSERT INTO detalle_raciones (id_racion,id_inventario,cantidad_consumida)
SELECT r.id_racion,i.id_inventario,2.00 FROM raciones r JOIN inventarios i ON i.codigo='INV-0018'
WHERE r.codigo='RAC-0028';

-- 11. BENEFICIARIOS QUE RECIBIERON CADA RACION.
-- Se insertan 17 alojados por cada una de las 28 raciones (476 asociaciones).
INSERT INTO detalle_beneficiarios_raciones (id_racion,id_beneficiario)
SELECT r.id_racion,b.id_beneficiario
FROM raciones r
JOIN beneficiarios b
  ON b.estado='ACTIVO'
 AND b.tipo_beneficiario='ALOJADO'
 AND b.fecha_registro <= r.fecha_entrega
 AND b.codigo IN ('B-0001','B-0002','B-0003','B-0004','B-0005','B-0006',
                  'B-0007','B-0008','B-0009','B-0010','B-0011','B-0012',
                  'B-0013','B-0014','B-0015','B-0016','B-0017')
WHERE r.codigo BETWEEN 'RAC-0001' AND 'RAC-0028'
  AND NOT EXISTS (
      SELECT 1 FROM detalle_beneficiarios_raciones dbr
      WHERE dbr.id_racion=r.id_racion
        AND dbr.id_beneficiario=b.id_beneficiario
  );


COMMIT;

-- VERIFICACION FINAL (consultas de solo lectura).
SELECT COUNT(*) AS beneficiarios_activos_alojados
FROM beneficiarios WHERE estado='ACTIVO' AND tipo_beneficiario='ALOJADO';

SELECT COUNT(*) AS ocupaciones_activas
FROM ocupaciones WHERE fecha_salida IS NULL;

SELECT r.codigo, r.fecha_entrega, r.tipo_comida, r.cantidad_alojados,
       r.cantidad_externos, r.cantidad, COUNT(dbr.id_beneficiario) AS personas_asociadas
FROM raciones r
LEFT JOIN detalle_beneficiarios_raciones dbr ON dbr.id_racion=r.id_racion
WHERE r.codigo BETWEEN 'RAC-0001' AND 'RAC-0028'
GROUP BY r.id_racion, r.codigo, r.fecha_entrega, r.tipo_comida,
         r.cantidad_alojados, r.cantidad_externos, r.cantidad
ORDER BY r.fecha_entrega, FIELD(r.tipo_comida,'DESAYUNO','ALMUERZO','TE','CENA');

-- ================================================================
-- 12. COMPROBACIONES FINALES
-- Los resultados esperados se indican en los comentarios.
-- ================================================================

-- Debe mostrar 26 filas: 17 ACTIVO y 9 RETIRADO; todos ALOJADO.
SELECT tipo_beneficiario, estado, COUNT(*) AS total
FROM beneficiarios
WHERE codigo BETWEEN 'B-0001' AND 'B-0026'
GROUP BY tipo_beneficiario, estado
ORDER BY estado;

-- Debe mostrar las habitaciones 101-106 y sus camas.
SELECT h.numero AS habitacion, c.codigo AS cama, c.estado
FROM habitaciones h
JOIN camas c ON c.id_habitacion=h.id_habitacion
WHERE h.codigo BETWEEN 'HAB-101' AND 'HAB-106'
ORDER BY h.numero,c.codigo;

-- Debe mostrar 17 ocupaciones activas del conjunto de beneficiarios de ejemplo.
SELECT COUNT(*) AS ocupaciones_activas_ejemplo
FROM ocupaciones o
JOIN beneficiarios b ON b.id_beneficiario=o.id_beneficiario
WHERE b.codigo BETWEEN 'B-0001' AND 'B-0026'
  AND o.fecha_salida IS NULL;

-- Debe mostrar 28 raciones entre 04/12/2026 y 10/12/2026.
SELECT COUNT(*) AS total_raciones,
       MIN(fecha_entrega) AS desde,
       MAX(fecha_entrega) AS hasta
FROM raciones
WHERE codigo BETWEEN 'RAC-0001' AND 'RAC-0028';

-- Cada racion debe tener 17 beneficiarios individuales, igual a cantidad_alojados.
-- La columna diferencia debe ser 0 en las 28 filas.
SELECT r.codigo,r.fecha_entrega,r.tipo_comida,r.cantidad_alojados,
       COUNT(dbr.id_detalle_beneficiario) AS beneficiarios_registrados,
       r.cantidad_alojados-COUNT(dbr.id_detalle_beneficiario) AS diferencia
FROM raciones r
LEFT JOIN detalle_beneficiarios_raciones dbr ON dbr.id_racion=r.id_racion
WHERE r.codigo BETWEEN 'RAC-0001' AND 'RAC-0028'
GROUP BY r.id_racion,r.codigo,r.fecha_entrega,r.tipo_comida,r.cantidad_alojados
ORDER BY r.fecha_entrega,r.codigo;

-- Debe mostrar 37 lotes de inventario y ningun stock negativo.
SELECT COUNT(*) AS lotes_inventario,
       SUM(cantidad < 0) AS stocks_negativos
FROM inventarios
WHERE codigo BETWEEN 'INV-0001' AND 'INV-0037';

-- En cada compra, diferencia_costos debe ser 0.
SELECT dn.codigo,dn.costo_total,COALESCE(SUM(dd.costo_lote),0) AS suma_detalles,
       dn.costo_total-COALESCE(SUM(dd.costo_lote),0) AS diferencia_costos
FROM donaciones dn
LEFT JOIN detalle_donaciones dd ON dd.id_donacion=dn.id_donacion
WHERE dn.codigo IN ('ING-0003','ING-0005','ING-0006','ING-0008','ING-0010','ING-0012','ING-0014')
GROUP BY dn.id_donacion,dn.codigo,dn.costo_total
ORDER BY dn.codigo;

-- Debe devolver 0 filas: verifica que no haya duplicados en el detalle por persona/racion.
SELECT id_racion,id_beneficiario,COUNT(*) AS repeticiones
FROM detalle_beneficiarios_raciones
GROUP BY id_racion,id_beneficiario
HAVING COUNT(*)>1;

-- Debe devolver 0 filas: verifica que cada detalle de donacion tenga su lote en inventario.
SELECT dd.codigo AS detalle_sin_inventario
FROM detalle_donaciones dd
LEFT JOIN inventarios i ON i.lote=dd.lote AND i.id_alimento=dd.id_alimento
LEFT JOIN donaciones dn ON dn.id_donacion=dd.id_donacion AND dn.id_comedor=i.id_comedor
WHERE dd.codigo BETWEEN 'DET-0001' AND 'DET-0037'
  AND i.id_inventario IS NULL;
