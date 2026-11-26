# language: es
Característica: EP01 - Registro inteligente de incidencias
  Como operario de planta y supervisor de producción
  Quiero capturar incidencias mediante voz, texto, fotografías y QR con asistencia de IA
  Para documentar no conformidades rápidamente sin detener la producción

  @US01
  Esquema del escenario: Registrar incidencia mediante mensaje de voz
    Dado que el operario "Luis Mendoza" inició sesión y seleccionó la máquina "<maquina>"
    Cuando graba un audio con calidad "<calidad>" y confianza de transcripción "<confianza>"
    Entonces el sistema responde con el estado "<resultado>" y muestra el mensaje "<mensaje>"

    Ejemplos:
      | maquina        | calidad | confianza | resultado         | mensaje                                                      |
      | Prensa-IMP-02  | Alta    | 0.94      | Borrador generado | Audio guardado y borrador estructurado listo para revisión   |
      | Torno-MET-04   | Baja    | 0.42      | Requiere acción   | Audio no comprensible; repita la grabación o continúe en texto |

  @US02
  Esquema del escenario: Registrar incidencia mediante formulario guiado
    Dado que el operario accede al formulario breve de registro de incidencias
    Cuando ingresa los siguientes datos del reporte:
      | campo       | valor         |
      | tipo_falla  | <tipo_falla>  |
      | maquina     | <maquina>     |
      | descripcion | <descripcion> |
      | urgencia    | <urgencia>    |
    Y confirma el envío del formulario
    Entonces el resultado del registro es "<resultado>" y el sistema muestra "<mensaje>"

    Ejemplos:
      | tipo_falla       | maquina       | descripcion                     | urgencia | resultado | mensaje                                         |
      | Desajuste color  | Prensa-IMP-02 | Repintado en pliegos de folleto | Alta     | Exitoso   | Incidencia registrada correctamente             |
      | Falla mecánica   |               | Corte 1 cm más corto en tubos   | Crítica  | Rechazado | Complete el campo obligatorio: máquina o área   |

  @US03
  Esquema del escenario: Adjuntar evidencia fotográfica a un reporte
    Dado que el operario está preparando un reporte de incidencia
    Cuando intenta adjuntar "<cantidad>" archivo(s) de tipo "<formato>" con tamaño "<tamano_mb>" MB
    Entonces la operación resulta "<resultado>" y el sistema muestra "<mensaje>"

    Ejemplos:
      | cantidad | formato | tamano_mb | resultado | mensaje                                             |
      | 2        | JPG     | 2.5       | Aceptado  | Vista previa generada y evidencia vinculada         |
      | 1        | BMP     | 12.0      | Rechazado | Formato o tamaño no permitido; seleccione otra foto |

  @US04
  Esquema del escenario: Estructurar automáticamente el reporte con IA
    Dado que existe una transcripción de reporte en proceso
    Cuando la IA procesa el texto "<transcripcion>"
    Entonces el borrador genera la estructura:
      | campo      | valor_esperado   |
      | maquina    | <maquina>        |
      | tipo_falla | <tipo_falla>     |
      | urgencia   | <urgencia>       |
      | estado     | <estado_campos>  |

    Ejemplos:
      | transcripcion                                                           | maquina       | tipo_falla      | urgencia  | estado_campos       |
      | Falla crítica en Prensa-IMP-02 por desajuste de color en lote de hoy    | Prensa-IMP-02 | Desajuste color | Crítica   | Completo            |
      | Se detectó un problema de fisura en los tubos recién cortados           | Pendiente     | Defecto físico  | Pendiente | Datos por confirmar |

  @US05
  Esquema del escenario: Revisar, corregir o cancelar el borrador antes de enviarlo
    Dado que el sistema muestra un borrador estructurado con estado "No enviado"
    Cuando el operario ejecuta la acción "<accion>" sobre el campo "<campo>" con valor "<valor>"
    Entonces el sistema responde con "<resultado>"

    Ejemplos:
      | accion   | campo    | valor   | resultado                                           |
      | Editar   | urgencia | Crítica | Borrador actualizado reemplazando la versión previa |
      | Cancelar | N/A      | N/A     | Solicita confirmación antes de descartar el borrador |

  @US06
  Esquema del escenario: Cambiar modalidad de captura y retomar borrador sin perder progreso
    Dado que el operario inició un reporte en modalidad "<modalidad_inicial>" para la máquina "Torno-MET-04"
    Cuando realiza la acción "<accion>" durante el mismo turno
    Entonces el sistema conserva los datos previos "<datos_conservados>" y mantiene el estado "<estado>"

    Ejemplos:
      | modalidad_inicial | accion                 | datos_conservados             | estado              |
      | Voz               | Cambiar a texto        | Máquina, fotos y descripción  | Edición activa      |
      | Texto             | Retomar tras interrupción | Último dato guardado       | Borrador recuperado |

  @US24
  Esquema del escenario: Clasificar o confirmar el tipo de incidencia
    Dado que el borrador tiene una categoría sugerida por IA "<sugerida_ia>"
    Cuando el operario selecciona la categoría "<elegida_usuario>" y confirma el reporte
    Entonces el sistema guarda la categoría final "<categoria_final>"

    Ejemplos:
      | sugerida_ia     | elegida_usuario | categoria_final |
      | Desajuste color | Desajuste color | Desajuste color |
      | Falla eléctrica | Falla mecánica  | Falla mecánica  |

  @US25
  Esquema del escenario: Recibir y validar urgencia sugerida por IA
    Dado que el reporte contiene el texto "<texto>"
    Cuando la IA sugiere urgencia "<sugerencia_ia>" y el operario selecciona "<decision_humana>"
    Entonces el sistema registra la urgencia final "<decision_humana>" y conserva la sugerencia original "<sugerencia_ia>"

    Ejemplos:
      | texto                                 | sugerencia_ia | decision_humana |
      | Riesgo de accidente por tubo fisurado | Crítica       | Crítica         |
      | Leve mancha en pliego de prueba       | Media         | Baja            |

  @US26
  Esquema del escenario: Identificar máquina mediante escaneo de código QR
    Dado que el operario abre el escáner QR desde la aplicación móvil
    Cuando escanea el código "<codigo_qr>" con estado "<estado_qr>"
    Entonces el sistema autocompleta "<equipo>" o muestra "<mensaje>"

    Ejemplos:
      | codigo_qr  | estado_qr | equipo                         | mensaje                                            |
      | QR-IMP-002 | Activo    | Prensa-IMP-02 / Impresión / S1 | Equipo identificado automáticamente                |
      | QR-OLD-999 | Inactivo  | Ninguno                        | Código inactivo; utilice búsqueda manual de equipo |

  @US27
  Esquema del escenario: Reutilizar datos de un reporte frecuente mediante plantilla
    Dado que existe la plantilla autorizada "<plantilla>" para fallas recurrentes
    Cuando el operario selecciona la plantilla y modifica la descripción a "<nueva_desc>"
    Entonces el sistema crea una incidencia nueva con fecha actual, sin evidencia previa y descripción "<nueva_desc>"

    Ejemplos:
      | plantilla              | nueva_desc                               |
      | Paro por repintado     | Repintado en tiraje de 500 folletos      |
      | Descalibración de corte| Corte desfasado en lote de tubos 2 pulg  |

  @US28
  Esquema del escenario: Registrar lote y cantidad afectada
    Dado que el operario está completando el impacto productivo del reporte
    Cuando ingresa lote "<lote>", cantidad "<cantidad>" y marca no_aplica "<no_aplica>"
    Entonces el sistema determina validación "<validacion>" y registra "<observacion>"

    Ejemplos:
      | lote      | cantidad | no_aplica | validacion | observacion                                |
      | LOT-2026A | 45       | No        | Válido     | Lote y cantidad vinculados a la incidencia |
      | N/A       | 0        | Sí        | Válido     | Justificación de "No aplica" registrada    |
      | LOT-2026B | -5       | No        | Inválido   | La cantidad afectada debe ser positiva     |
