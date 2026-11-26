# language: es
Característica: EP02 - Seguimiento y cierre de incidencias
  Como supervisor de producción y operario de planta
  Quiero gestionar, priorizar, atender y cerrar las incidencias con trazabilidad completa
  Para asegurar su resolución oportuna y evitar fallas recurrentes

  @US07
  Esquema del escenario: Recibir confirmación y código único de seguimiento
    Dado que el operario confirmó el envío de una incidencia
    Cuando el estado de conectividad con el servidor es "<conexion>"
    Entonces el sistema muestra el estado "<estado_envio>" y entrega "<codigo>"

    Ejemplos:
      | conexion    | estado_envio | codigo       |
      | Estable     | Registrada   | INC-2026-041 |
      | Sin conexión| Pendiente    | Reintentar   |

  @US08
  Escenario: Visualizar bandeja priorizada por urgencia y antigüedad
    Dado que el supervisor "Carlos Villanueva" inicia sesión en la plataforma web
    Y existen las siguientes incidencias abiertas:
      | codigo       | maquina       | urgencia | antiguedad_min | estado  |
      | INC-2026-040 | Torno-MET-04  | Media    | 90             | Abierta |
      | INC-2026-041 | Prensa-IMP-02 | Crítica  | 15             | Abierta |
      | INC-2026-042 | Cortadora-01  | Crítica  | 45             | Abierta |
      | INC-2026-043 | Overlock-03   | Alta     | 30             | Abierta |
    Cuando abre la bandeja de incidencias
    Entonces el sistema lista los registros en el orden "INC-2026-042, INC-2026-041, INC-2026-043, INC-2026-040"

  @US09
  Esquema del escenario: Consultar detalle, transcripción y evidencia de una incidencia
    Dado que el supervisor selecciona la incidencia "<codigo>" que tiene "<fotos>" fotografía(s) adjunta(s)
    Cuando abre la vista de detalle
    Entonces el sistema muestra datos estructurados, audio, transcripción, historial y el aviso visual "<aviso_fotos>"

    Ejemplos:
      | codigo       | fotos | aviso_fotos                       |
      | INC-2026-041 | 2     | Galería con 2 imágenes cargadas   |
      | INC-2026-042 | 0     | No se adjuntó evidencia visual    |

  @US10
  Esquema del escenario: Asignar prioridad y responsable a una incidencia
    Dado que la incidencia "INC-2026-041" se encuentra en estado "Abierta"
    Cuando el supervisor intenta asignar al usuario "<responsable>" con estado "<estado_usuario>" y prioridad "<prioridad>"
    Entonces la asignación resulta "<resultado>" y el sistema muestra "<mensaje>"

    Ejemplos:
      | responsable    | estado_usuario | prioridad | resultado | mensaje                                         |
      | Técnico Ramos  | Activo         | Crítica   | Exitosa   | Asignación guardada y responsable notificado    |
      | Técnico Torres | Inactivo       | Alta      | Rechazada | Usuario inactivo; seleccione otro responsable   |

  @US11
  Esquema del escenario: Actualizar estado y ejecutar cierre controlado de incidencia
    Dado que la incidencia "INC-2026-041" está en estado "En proceso"
    Cuando el supervisor intenta cambiar el estado a "<nuevo_estado>" con causa "<causa>" y acción "<accion>"
    Entonces el sistema responde "<resultado>" y registra el cambio en el historial

    Ejemplos:
      | nuevo_estado | causa                   | accion                     | resultado |
      | En revisión  |                         | Ajuste preliminar de tinta | Permitido |
      | Cerrada      | Descalibración rodillo  | Calibración y prueba OK    | Permitido |
      | Cerrada      |                         |                            | Bloqueado |

  @US12
  Esquema del escenario: Recibir notificaciones de avance y cierre
    Dado que el operario "Luis Mendoza" registró la incidencia "INC-2026-041"
    Cuando el supervisor actualiza el estado a "<nuevo_estado>"
    Entonces el operario recibe una notificación con "<nuevo_estado>" y al pulsarla abre el resumen de "INC-2026-041"

    Ejemplos:
      | nuevo_estado |
      | Asignada     |
      | En proceso   |
      | Cerrada      |

  @US13
  Esquema del escenario: Buscar y filtrar el historial de incidencias
    Dado que el supervisor accede al historial de incidencias
    Cuando aplica los filtros:
      | periodo   | area      | maquina       | estado  | tipo            |
      | <periodo> | <area>    | <maquina>     | <estado>| <tipo>          |
    Entonces el sistema muestra "<coincidencias>" registro(s) y el mensaje "<mensaje>"

    Ejemplos:
      | periodo    | area      | maquina       | estado  | tipo            | coincidencias | mensaje                            |
      | 2026-10    | Impresión | Prensa-IMP-02 | Cerrada | Desajuste color | 3             | Resultados filtrados correctamente |
      | 2025-01    | Textil    | Overlock-99   | Abierta | Falla eléctrica | 0             | Sin coincidencias; limpiar filtros |

  @US29
  Esquema del escenario: Solicitar y recibir aclaración del reportante
    Dado que la incidencia "INC-2026-042" presenta información ambigua
    Cuando el actor "<actor>" envía el mensaje "<mensaje>"
    Entonces el estado cambia a "<estado_resultante>" y se notifica a "<destinatario>"

    Ejemplos:
      | actor      | mensaje                             | estado_resultante       | destinatario |
      | Supervisor | ¿Cuántos tubos salieron fisurados?  | Pendiente de aclaración | Operario     |
      | Operario   | Fueron 12 tubos del lote LOT-2026A  | En revisión             | Supervisor   |

  @US30
  Esquema del escenario: Agregar comentarios y nueva evidencia durante la atención
    Dado que un usuario autorizado visualiza la incidencia "INC-2026-041"
    Cuando publica el comentario "<comentario>" con archivo "<archivo>" de tipo "<formato>"
    Entonces el comentario queda "<estado_comentario>" y el archivo queda "<estado_archivo>"

    Ejemplos:
      | comentario                 | archivo      | formato | estado_comentario | estado_archivo |
      | Pliego corregido tras test | prueba01.png | PNG     | Guardado          | Adjuntado      |
      | Revisar informe externo    | virus.exe    | EXE     | Guardado          | Rechazado      |

  @US31
  Esquema del escenario: Escalar automáticamente incidencias críticas o vencidas
    Dado que una incidencia crítica tiene estado "<estado_actual>" y tiempo transcurrido "<minutos>" minutos (límite 30 min)
    Cuando se ejecuta la regla de escalamiento automático
    Entonces el sistema ejecuta la acción "<accion>"

    Ejemplos:
      | estado_actual | minutos | accion                                                  |
      | Abierta       | 35      | Notificar al supervisor y al responsable de escalamiento |
      | Cerrada       | 45      | No escalar y conservar registro de cierre               |

  @US32
  Esquema del escenario: Reabrir una incidencia cerrada con control de permisos
    Dado que la incidencia "INC-2026-041" está en estado "Cerrada"
    Cuando el usuario con rol "<rol>" intenta reabrirla indicando motivo "<motivo>"
    Entonces la operación es "<resultado>" y el cierre anterior se mantiene en el historial

    Ejemplos:
      | rol        | motivo                        | resultado |
      | Supervisor | El defecto reapareció hoy     | Permitida |
      | Operario   | Solicito revisar nuevamente   | Rechazada |

  @US33
  Esquema del escenario: Vincular incidencias relacionadas o marcar duplicados
    Dado que existen los reportes "INC-2026-041" y "INC-2026-044" sobre la misma máquina
    Cuando el supervisor aplica la relación "<tipo_relacion>"
    Entonces el sistema ejecuta "<comportamiento>"

    Ejemplos:
      | tipo_relacion | comportamiento                                                        |
      | Relacionada   | Muestra el vínculo bidireccional en el historial de ambas incidencias |
      | Duplicada     | Conserva ambas evidencias y centraliza el seguimiento en la principal |

  @US34
  Esquema del escenario: Configurar tiempos objetivo (SLA) según urgencia
    Dado que el administrador accede a la configuración de tiempos objetivo
    Cuando actualiza el SLA de urgencia "<urgencia>" a "<min_respuesta>" min de respuesta y "<min_cierre>" min de cierre
    Entonces la regla se aplica a nuevas incidencias y los casos previos vencidos "<impacto_previos>"

    Ejemplos:
      | urgencia | min_respuesta | min_cierre | impacto_previos            |
      | Crítica  | 15            | 120        | No se alteran retroactivamente |
      | Alta     | 30            | 240        | No se alteran retroactivamente |
