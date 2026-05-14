CREATE OR REPLACE FUNCTION aplicar_descuento_tarifa()
RETURNS TRIGGER AS $$
DECLARE
    v_descuento DECIMAL(5, 2);
BEGIN
    SELECT TP.descuento_tarifa
    INTO v_descuento
    FROM usuario_sube US
    JOIN tipo_persona TP ON US.id_tipo_persona = TP.id
    WHERE US.id = NEW.id_sube;

    IF v_descuento IS NOT NULL THEN
        NEW.tarifa := NEW.tarifa * (1 - v_descuento / 100);
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER AplicarDescuentoTarifa
BEFORE INSERT ON boleto_viaje
FOR EACH ROW
EXECUTE FUNCTION aplicar_descuento_tarifa();


CREATE OR REPLACE FUNCTION actualizar_saldo_sube_viaje()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE usuario_sube
    SET saldo = saldo - NEW.tarifa
    WHERE id = NEW.id_sube;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER ActualizarSaldoSubeViaje
AFTER INSERT ON boleto_viaje
FOR EACH ROW
EXECUTE FUNCTION actualizar_saldo_sube_viaje();


CREATE OR REPLACE FUNCTION impedir_carga_sube_inactiva()
RETURNS TRIGGER AS $$
DECLARE
    v_estado_usuario INTEGER;
    v_nombre_estado VARCHAR(50);
BEGIN
    SELECT us.id_estado, e.estado
    INTO v_estado_usuario, v_nombre_estado
    FROM usuario_sube us
    JOIN estado e ON us.id_estado = e.id
    WHERE us.id = NEW.id_sube;

    -- ID 2 corresponde a Inactivo
    IF v_estado_usuario = 2 THEN
        RAISE EXCEPTION 'Error: No se puede recargar una tarjeta con estado (%). ID de usuario: %',
        v_nombre_estado, NEW.id_sube;
        RETURN NULL;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER ImpedirCargaSubeInactiva
BEFORE INSERT ON recarga
FOR EACH ROW
EXECUTE FUNCTION impedir_carga_sube_inactiva();


CREATE OR REPLACE FUNCTION actualizar_saldo_sube_recarga()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE usuario_sube
    SET saldo = saldo + NEW.monto
    WHERE id = NEW.id_sube;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER ActualizarSaldoSubeRecarga
AFTER INSERT ON recarga
FOR EACH ROW
EXECUTE FUNCTION actualizar_saldo_sube_recarga();


CREATE OR REPLACE FUNCTION obtener_choferes_excedidos()
RETURNS TABLE(
    nombre VARCHAR,
    apellido VARCHAR,
    fecha DATE,
    horas_trabajadas NUMERIC
) AS $$
BEGIN
    RETURN QUERY
    SELECT ch.nombre, ch.apellido, t.fecha,
           ROUND(EXTRACT(EPOCH FROM (t.hora_fin - t.hora_inicio)) / 3600, 2) AS horas_trabajadas
    FROM turno t
    JOIN chofer ch ON ch.id = t.id_chofer
    WHERE (t.hora_fin - t.hora_inicio) > INTERVAL '8 hours';
END;
$$ LANGUAGE plpgsql;


CREATE OR REPLACE FUNCTION obtener_usuarios_inactivos()
RETURNS TABLE(
    id INTEGER,
    nombre VARCHAR,
    apellido VARCHAR,
    dni VARCHAR,
    fecha_alta DATE,
    saldo DECIMAL(10,2)
) AS $$
BEGIN
    RETURN QUERY 
    SELECT u.id, u.nombre, u.apellido, u.dni, u.fecha_alta, u.saldo
    FROM usuario_sube u
    LEFT JOIN boleto_viaje b ON u.id = b.id_sube AND b.fecha >= CURRENT_DATE - INTERVAL '90 days'
    LEFT JOIN recarga r ON u.id = r.id_sube AND r.fecha >= CURRENT_DATE - INTERVAL '90 days'
    WHERE b.id IS NULL AND r.id IS NULL;
END;
$$ LANGUAGE plpgsql;