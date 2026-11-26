# language: es
Característica: EP05 - Seguridad, conectividad limitada, rendimiento y disponibilidad
  Como propietario, supervisor y operario de CalidadVoz
  Quiero que la plataforma sea segura, funcione sin conexión, responda rápido y esté disponible
  Para confiar en la integridad y continuidad operativa del sistema en planta

  @US19 @RNF-Seguridad
  Esquema del escenario: Control de acceso por rol y auditoría de cambios
    Dado que un usuario autenticado con rol "<rol>" intenta "<accion>" sobre "INC-2026-041"
    Cuando el sistema valida permisos y procesa la solicitud
    Entonces el resultado es "<resultado>" y el registro de auditoría indica "<auditoria>"

    Ejemplos:
      | rol        | accion                       | resultado | auditoria                                      |
      | Supervisor | Cambiar prioridad a Crítica  | Permitido | Usuario, fecha, valor anterior y valor nuevo   |
      | Operario   | Consultar costos de planta   | Denegado  | Intento de acceso no autorizado registrado     |

  @US20 @RNF-Offline
  Esquema del escenario: Guardado local cifrado y sincronización posterior sin duplicados
    Dado que el dispositivo móvil del operario se encuentra en estado "<red_inicial>"
    Cuando completa el reporte "<borrador_id>" y luego la red cambia a "<red_final>"
    Entonces el almacenamiento local se marca como "<estado_local>" y el servidor registra "<envios_servidor>" envío(s)

    Ejemplos:
      | red_inicial  | borrador_id | red_final    | estado_local             | envios_servidor |
      | Sin conexión | OFF-001     | Sin conexión | Cifrado / Pendiente      | 0               |
      | Sin conexión | OFF-001     | Conectado    | Sincronizado con código  | 1               |

  @US21 @RNF-Rendimiento
  Esquema del escenario: Tiempos de respuesta adecuados en vistas principales y análisis IA
    Dado que el usuario cuenta con conexión estable
    Cuando solicita la operación "<operacion>" con tiempo de procesamiento "<tiempo_seg>" segundos
    Entonces el sistema cumple "<criterio_respuesta>"

    Ejemplos:
      | operacion                 | tiempo_seg | criterio_respuesta                                            |
      | Cargar bandeja web        | 1.8        | Contenido visible en <= 3 segundos (percentil 95)             |
      | Abrir detalle incidencia  | 2.4        | Contenido visible en <= 3 segundos (percentil 95)             |
      | Análisis de patrones IA   | 5.2        | Muestra indicador de progreso y evita duplicar la solicitud   |

  @US22 @RNF-Disponibilidad
  Esquema del escenario: Disponibilidad mensual del servicio y alerta ante caídas
    Dado que CalidadVoz opera en producción bajo monitoreo continuo
    Cuando se evalúa el evento "<evento>" con disponibilidad mensual "<disponibilidad>"
    Entonces el sistema determina cumplimiento "<estado_sla>" y ejecuta "<accion>"

    Ejemplos:
      | evento                    | disponibilidad | estado_sla  | accion                                        |
      | Operación mensual normal  | 99.7%          | Cumple      | Reporte mensual SLA aprobado (>= 99.5%)       |
      | Caída del servicio API    | 99.4%          | Alerta      | Dispara alerta y activa plan de recuperación  |
