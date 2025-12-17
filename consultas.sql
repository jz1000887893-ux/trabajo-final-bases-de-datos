SELECT 
    u.usuario_id,
    u.tipo_documento,
    u.numero_de_documento,
    u.primer_nombre,
    u.segundo_nombre,
    u.primer_apellido,
    u.segundo_apellido,
    u.email,
    u.celular,
    pu.nombre AS perfil,
    eu.estado,
    u.fecha_creacion
FROM usuario u
JOIN perfil_usuario pu 
    ON u.perfil_usuario_perfil_id = pu.perfil_id
JOIN estado_usuario eu 
    ON u.estado_usuario_id_estado = eu.id_estado;


SELECT
    v.id_vehiculos,
    v.placa,
    v.color,
    v.marca,
    v.modelo,
    CONCAT(u.primer_nombre,' ',u.primer_apellido) AS propietario
FROM vehiculos v
JOIN usuario u 
    ON v.usuario_usuario_id = u.usuario_id;


SELECT
    v.placa,
    m.fecha_entrada,
    m.hora_entrada
FROM movimientos_parqueadero m
JOIN vehiculos v 
    ON m.vehiculos_id_vehiculos = v.id_vehiculos;


SELECT
    v.placa,
    m.fecha_salida,
    m.hora_salida
FROM movimientos_parqueadero m
JOIN vehiculos v 
    ON m.vehiculos_id_vehiculos = v.id_vehiculos;


SELECT
    i.id_incidencias,
    v.placa,
    i.fecha,
    i.hora,
    i.tipo_incidencia
FROM incidencias i
JOIN vehiculos v 
    ON i.vehiculos_id_vehiculos = v.id_vehiculos;


SELECT 
    p.dia_semana,
    COUNT(*) AS total_vehiculos_restringidos
FROM vehiculos v
JOIN pico_placa p
    ON RIGHT(v.placa,1) = p.ultimo_digito
WHERE p.dia_semana = 'Lunes';


SELECT
    m.fecha_entrada,
    COUNT(c.id_celdas) AS total_celdas_ocupadas
FROM celdas c
JOIN vehiculos v 
    ON c.vehiculos_id_vehiculos = v.id_vehiculos
JOIN movimientos_parqueadero m 
    ON v.id_vehiculos = m.vehiculos_id_vehiculos
WHERE c.estado = 'ocupado'
GROUP BY m.fecha_entrada;


SELECT
    c.codigo,
    COUNT(*) AS veces_usada
FROM celdas c
JOIN vehiculos v 
    ON c.vehiculos_id_vehiculos = v.id_vehiculos
JOIN movimientos_parqueadero m 
    ON v.id_vehiculos = m.vehiculos_id_vehiculos
WHERE m.fecha_entrada BETWEEN '2025-03-01' AND '2025-03-05'
GROUP BY c.codigo
ORDER BY veces_usada DESC;


SELECT
    v.placa,
    COUNT(m.movimiento_id) AS total_ingresos
FROM movimientos_parqueadero m
JOIN vehiculos v 
    ON m.vehiculos_id_vehiculos = v.id_vehiculos
GROUP BY v.placa
ORDER BY total_ingresos DESC;


SELECT
    m.fecha_entrada,
    m.hora_entrada,
    COUNT(*) AS total_ingresos
FROM movimientos_parqueadero m
GROUP BY m.fecha_entrada, m.hora_entrada
ORDER BY total_ingresos DESC;