// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get usageThisWeek => 'Esta semana';

  @override
  String get address => 'Dirección';

  @override
  String get redo => 'Rehacer';

  @override
  String get accessControlAllowDesc =>
      'Solo las apps seleccionadas usan la VPN';

  @override
  String get exportFile => 'Exportar archivo';

  @override
  String get add => 'Añadir';

  @override
  String get clearDnsCache => 'Borrar la caché DNS';

  @override
  String get disclaimerThirdPartyTitle => 'Contenido de terceros';

  @override
  String get addCondition => 'Añadir condición';

  @override
  String get minIdleSessions => 'Mín. de sesiones inactivas';

  @override
  String get invalidProfileQrcode =>
      'Este código QR no contiene un enlace de perfil';

  @override
  String get tailnetChange => '¿Cambiar los ajustes de Tailscale?';

  @override
  String get silentLaunch => 'Inicio silencioso';

  @override
  String get no => 'No';

  @override
  String get bypassPrivateRoute => 'Omitir direcciones privadas';

  @override
  String get noData => 'Sin datos';

  @override
  String get mitmFetchConnection => 'Error de descarga: se perdió la conexión';

  @override
  String get trustSubscriptionDesc =>
      'Una suscripción de confianza conserva sus entradas, que pueden quedar abiertas a la red local sin autenticación.';

  @override
  String get process => 'Proceso';

  @override
  String get invalidIconSet => 'No es un conjunto de iconos válido';

  @override
  String get testInterval => 'Intervalo de prueba';

  @override
  String get allowBypass => 'Permitir que las apps eludan la VPN';

  @override
  String get confirmClearAllData =>
      '¿Seguro que quieres borrar todos los datos?';

  @override
  String get remoteDnsResolve => 'Resolución DNS remota';

  @override
  String get ipTypeHosting => 'Centro de datos';

  @override
  String get tproxyPort => 'Puerto TProxy';

  @override
  String get request => 'Solicitud';

  @override
  String tailnetSwitching(Object name) {
    return 'Cambiando a $name…';
  }

  @override
  String get pureBlack => 'Negro puro';

  @override
  String get actionProxy => 'Proxy del sistema';

  @override
  String get tapIconToRetry => 'Toca el icono para reintentar';

  @override
  String get ipAddress => 'Dirección IP';

  @override
  String get idleSessionCheckInterval =>
      'Intervalo de comprobación de sesiones inactivas (s)';

  @override
  String get updateInstallPermissionDesc =>
      'JiahaoClash aún no tiene permiso para instalar aplicaciones, así que Android bloquearía esta actualización. Activa «Instalar aplicaciones desconocidas» para JiahaoClash en los ajustes del sistema y vuelve para instalar la actualización.';

  @override
  String serviceAbnormalCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemas',
      one: '1 problema',
    );
    return '$_temp0';
  }

  @override
  String get fr => 'Francés';

  @override
  String get dialog => 'Diálogo';

  @override
  String get actionDirectMode => 'Modo directo';

  @override
  String get singleShareLinkOnly =>
      'Introduce aquí un solo enlace; para varios, usa la edición rápida de la lista';

  @override
  String get brightness => 'Brillo';

  @override
  String get network => 'Red';

  @override
  String get testWhenUsed => 'Probar al usarse';

  @override
  String get applyNow => 'Aplicar';

  @override
  String mitmSkipSection(Object section) {
    return 'La sección [$section] no es compatible';
  }

  @override
  String get inputProxyGroupName => 'Introduce el nombre del grupo de proxies';

  @override
  String get startFromScratch => 'Empezar desde cero';

  @override
  String get extraLarge => 'Muy grande';

  @override
  String get turnOff => 'Desactivar';

  @override
  String get tcpConcurrent => 'TCP concurrente';

  @override
  String get maxStreams => 'Máx. de flujos';

  @override
  String get updateReady => 'Actualización lista';

  @override
  String get password => 'Contraseña';

  @override
  String get failureRefused => 'Rechazada';

  @override
  String get fakeipFilterDesc =>
      'Estos dominios reciben su IP real en lugar de una Fake-IP. En modo whitelist, solo ellos reciben Fake-IP.';

  @override
  String get subscriptionInfo => 'Información de la suscripción';

  @override
  String get copyResponseBody => 'Copiar cuerpo de la respuesta';

  @override
  String get proxyGroup => 'Grupo de proxies';

  @override
  String get memoryInfo => 'Memoria';

  @override
  String get autoCloseConnections => 'Cerrar conexiones automáticamente';

  @override
  String get usageThisMonth => 'Este mes';

  @override
  String get tailnetCurrentExit => 'Salida actual';

  @override
  String get loading => 'Cargando…';

  @override
  String get networkTakeover => 'Control del tráfico';

  @override
  String get addRule => 'Añadir regla';

  @override
  String get mitmModuleUnreadableRisk =>
      'No se pudo leer el archivo del módulo, así que no se sabe qué cambia. Actívalo solo si confías en su origen.';

  @override
  String get mitmRuleCopiedForStash =>
      'Este módulo es una sobrescritura de Stash, así que la regla se copió para que la añadas a mano.';

  @override
  String get notSelectedTip =>
      'No se puede seleccionar el grupo de proxies actual';

  @override
  String get mitmScriptGeneric => 'Genérico';

  @override
  String get memoryDistribution => 'Distribución';

  @override
  String get batchUrlInputTip => 'Una URL por línea';

  @override
  String get ruleActionDscpDesc =>
      'Coincide con la marca DSCP (solo entrada UDP de tproxy)';

  @override
  String get elapsed => 'Tardó';

  @override
  String get urlRewrite => 'Reescritura de URL';

  @override
  String get disclaimerAcknowledgeTip =>
      'Para confirmar que lo entiendes, lee la siguiente declaración y marca la casilla de abajo:';

  @override
  String get ipScoreNoDeductions => 'Sin descuentos';

  @override
  String get failureOther => 'Otro error';

  @override
  String get viewAll => 'Ver todo';

  @override
  String get copyDestination => 'Copiar destino';

  @override
  String get excludeDstPort => 'Puertos de destino excluidos';

  @override
  String get iconSets => 'Conjuntos de iconos';

  @override
  String get ruleActionDomainKeywordDesc =>
      'Coincide con una palabra clave del dominio';

  @override
  String get ruleActionSrcIpSuffixDesc =>
      'Coincide con un rango de sufijo de IP de origen';

  @override
  String get addCustomProxy => 'Añadir proxy';

  @override
  String get delayTestTimeout => 'Tiempo de espera de la prueba de latencia';

  @override
  String get tintedStyle => 'Tintado';

  @override
  String get fallbackFilter => 'Filtro de respaldo';

  @override
  String get serviceFailed => 'Error en la comprobación';

  @override
  String get destination => 'Destino';

  @override
  String systemProxyFailed(Object reason) {
    return 'No se pudo configurar el proxy del sistema: $reason';
  }

  @override
  String get initFailed => 'Error al iniciar';

  @override
  String get coreUnavailableTip =>
      'El núcleo no está en marcha. Inténtalo de nuevo cuando haya arrancado.';

  @override
  String get mitmScriptCron => 'Programado';

  @override
  String get mitmRequestRulesDesc =>
      'Las reglas URL-REGEX y USER-AGENT funcionan como reescrituras de URL; en HTTPS, solo para los hosts de la lista.';

  @override
  String get restartCore => 'Reiniciar núcleo';

  @override
  String mitmOldCertificateLeftTip(Object name) {
    return 'No se pudo quitar el certificado antiguo, $name. Quítalo tú de las raíces de confianza.';
  }

  @override
  String get view => 'Ver';

  @override
  String get usageHosts => 'Nombres de host';

  @override
  String get updateDownloadStarted =>
      'Se inició la descarga de la actualización. Consulta el progreso en el panel.';

  @override
  String get usageDomainDetail => 'Detalles del dominio';

  @override
  String get ruleActionNetworkDesc => 'Coincide con TCP o UDP';

  @override
  String httpConditionValuesIn(String field) {
    return '$field en la lista';
  }

  @override
  String get required => 'Obligatorio';

  @override
  String get action => 'Acción';

  @override
  String get portHopping => 'Salto de puertos';

  @override
  String get tailnetStopTip =>
      'Se cerrará cualquier conexión activa de Tailscale.';

  @override
  String get owningConnection => 'Conexión';

  @override
  String get hasCacheChange => '¿Guardar los cambios en la caché?';

  @override
  String get fakeipRange6 => 'Rango Fake-IP (IPv6)';

  @override
  String get localProxies => 'Proxies locales';

  @override
  String get skipServerCertVerify =>
      'Omitir la verificación del certificado del servidor';

  @override
  String get hostKeyAlgorithms => 'Algoritmos de clave de host';

  @override
  String get providers => 'Recursos externos';

  @override
  String get hue => 'Tono';

  @override
  String get certFingerprint => 'Huella del certificado';

  @override
  String get tailnetSignInTitle => 'Inicia sesión en Tailscale';

  @override
  String get geoResources => 'Geo';

  @override
  String get tailnetApprovalDesc =>
      'Sesión iniciada. Se conecta cuando un administrador apruebe el dispositivo.';

  @override
  String get memoryUdpStateEstimated => 'Estado UDP (est.)';

  @override
  String get port => 'Puerto';

  @override
  String get coreStoppedDesc => 'La app perdió la conexión con el núcleo';

  @override
  String get loose => 'Amplio';

  @override
  String mitmFileTooLarge(Object size) {
    return 'El archivo supera los $size MB';
  }

  @override
  String get proxies => 'Proxies';

  @override
  String get obfsParam => 'Parámetro de ofuscación';

  @override
  String get docked => 'Fija';

  @override
  String get style => 'Estilo';

  @override
  String get congestionControl => 'Control de congestión';

  @override
  String httpRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count solicitudes HTTP',
      one: '1 solicitud HTTP',
    );
    return '$_temp0';
  }

  @override
  String get checkCertificate => 'Verificar certificados TLS';

  @override
  String captureSamples(Object count) {
    return 'Últimas solicitudes HTTP ($count)';
  }

  @override
  String get mitmCertificateRefused => 'El cliente rechazó el certificado';

  @override
  String get ipQualityRisky => 'Arriesgada';

  @override
  String accessControlSelectedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seleccionadas',
      one: '$count seleccionada',
    );
    return '$_temp0';
  }

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String get testUrl => 'URL de prueba';

  @override
  String proxyGroupsCount(num count, Object label) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$label grupos de proxies',
      one: '1 grupo de proxies',
    );
    return '$_temp0';
  }

  @override
  String get cacheMaxSize => 'Tamaño de caché';

  @override
  String get memoryEstimateDesc =>
      'Valor estimado; puede diferir de lo que indica el sistema.';

  @override
  String get addressTip => 'Introduce una dirección WebDAV válida';

  @override
  String get replace => 'Reemplazar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get memoryBody => 'Cuerpos MITM';

  @override
  String get usageDomains => 'Dominios';

  @override
  String get tailnetIdle => 'Se conecta al iniciar';

  @override
  String get connectionStats => 'Estadísticas de conexión';

  @override
  String alreadyInLocalProxies(Object name) {
    return '$name ya está en proxies locales';
  }

  @override
  String get backupSuccess => 'Copia de seguridad completada';

  @override
  String configWarningPlaces(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lugares',
      one: '1 lugar',
    );
    return '$_temp0';
  }

  @override
  String get profileUrlNullValidationDesc => 'Introduce la URL del perfil';

  @override
  String get time => 'Hora';

  @override
  String get editCondition => 'Editar condición';

  @override
  String get bodyRewrite => 'Reescritura del cuerpo';

  @override
  String get copyDomain => 'Copiar dominio';

  @override
  String createProfileFromUrlTip(Object url) {
    return '¿Quieres crear un perfil a partir de $url?';
  }

  @override
  String mitmCertificateSavedTip(Object fileName) {
    return 'Se guardó $fileName en Descargas. Instálalo en Ajustes › Seguridad › Cifrado y credenciales › Instalar un certificado › Certificado de CA.';
  }

  @override
  String get clearText => 'Borrar';

  @override
  String get ruleActionDomainDesc => 'Coincide con el dominio completo';

  @override
  String get ruleActionInNameDesc => 'Coincide con el nombre de la entrada';

  @override
  String get inputExitName => 'Introduce el nombre de la salida';

  @override
  String get regenerateCertificate => 'Regenerar certificado';

  @override
  String get mitmScriptNoOutput => 'El script terminó sin salida';

  @override
  String get authorize => 'Autorizar';

  @override
  String get vividStyle => 'Vivo';

  @override
  String get editorUnavailable => 'Editor no disponible';

  @override
  String get backgroundBlur => 'Desenfoque de fondo';

  @override
  String mitmClientSourceRisk(Object addresses) {
    return 'Solo descifra el tráfico de estos clientes: $addresses. Con TUN activado, las apps de este dispositivo llegan desde la dirección de TUN, así que pueden quedar fuera.';
  }

  @override
  String backupTooLarge(Object size) {
    return 'El tamaño descomprimido de la copia de seguridad supera el límite de $size MB';
  }

  @override
  String get mitmRunScript => 'Ejecutar ahora';

  @override
  String get profileAutoUpdateIntervalInvalidValidationDesc =>
      'Introduce un intervalo válido';

  @override
  String get discoverNewVersion => 'Nueva versión disponible';

  @override
  String get tip => 'Consejo';

  @override
  String get disableIcmpForwardingDesc =>
      'Con el reenvío ICMP desactivado, ping ya no muestra la latencia real.';

  @override
  String get clientFingerprint => 'Huella del cliente';

  @override
  String get skipVerifyHostname => 'Hosts sin verificación de certificado';

  @override
  String get ruleSetInvalidTip =>
      'Este archivo no se puede leer como conjunto de reglas';

  @override
  String get httpRequestsMissing =>
      'Las solicitudes enviadas antes de activar la captura, o ya borradas, no aparecen.';

  @override
  String get networkType => 'Tipo de red';

  @override
  String get closeConnection => 'Cerrar conexión';

  @override
  String get pluginHost => 'Host del complemento';

  @override
  String get recordType => 'Tipo de registro';

  @override
  String get disabled => 'Desactivado';

  @override
  String get submit => 'Enviar';

  @override
  String get qrcodeDesc => 'Escanea un código QR para obtener un perfil';

  @override
  String get providerInUse =>
      'Otros perfiles lo usan y dejarán de funcionar correctamente si se elimina. ¿Eliminarlo?';

  @override
  String get messageTestTip => 'Esto es un mensaje.';

  @override
  String get condition => 'Condición';

  @override
  String get persistentKeepalive => 'Keepalive persistente (s)';

  @override
  String get deviceName => 'Nombre del dispositivo';

  @override
  String get tabAnimation => 'Animación de pestañas';

  @override
  String get appIconDesign => 'Diseño del icono de la app';

  @override
  String validUntil(Object date) {
    return 'Válido hasta el $date';
  }

  @override
  String get dnsRefused => 'Rechazada por el servidor ascendente';

  @override
  String get ruleActionProcessPathDesc =>
      'Coincide con la ruta completa del proceso';

  @override
  String get vpnAddressSpace6 => 'DNS (+1) fuera de la subred.';

  @override
  String get actionTun => 'TUN';

  @override
  String get shareLinksInvalid => 'No se pudo leer ningún proxy de los enlaces';

  @override
  String get runTime => 'Tiempo de ejecución';

  @override
  String get search => 'Buscar';

  @override
  String get profileAutoUpdateIntervalNullValidationDesc =>
      'Introduce el intervalo de actualización automática';

  @override
  String get ruleActionSrcGeoipDesc =>
      'Coincide con el código de país de la IP de origen';

  @override
  String get updateDownloadFailed => 'No se pudo descargar la actualización.';

  @override
  String get memoryRuleCount => 'Reglas principales';

  @override
  String get ipType => 'Tipo';

  @override
  String get tunStartFailed =>
      'TUN no pudo iniciarse y no se volverá a intentar en esta ejecución.';

  @override
  String get mitmModuleInvalid =>
      'No es un módulo de Surge, un plugin de Loon, un fragmento de Quantumult X ni una sobrescritura de Stash';

  @override
  String get tailnetWaiting => 'Esperando al servicio';

  @override
  String get themeMode => 'Modo del tema';

  @override
  String get dark => 'Oscuro';

  @override
  String get tailnetCheckExit =>
      'Comprueba el nodo de salida actual antes de volver a intentarlo.';

  @override
  String get disclaimer => 'Aviso legal';

  @override
  String get ruleActionGeositeDesc => 'Coincide con los dominios de Geosite';

  @override
  String get installUpdate => 'Instalar actualización';

  @override
  String get customExit => 'Salida personalizada';

  @override
  String get memoryIpSource => 'Tamaño de la fuente GeoIP';

  @override
  String get captureOverview => 'Resumen de captura';

  @override
  String get invalidLinkTip =>
      'No es un enlace de suscripción ni un enlace para compartir proxies';

  @override
  String get connectionReceiveWindow => 'Ventana de recepción por conexión';

  @override
  String get usageWeek => 'Semana';

  @override
  String get delay => 'Latencia';

  @override
  String get httpAnswerReject => 'Rechazada';

  @override
  String get specialRules => 'Reglas especiales';

  @override
  String get httpBodyNotKept => 'No se registró por falta de memoria.';

  @override
  String get memoryNativeHeapInUse => 'Memoria nativa en uso';

  @override
  String get connectionReuse => 'Reutilización de conexiones';

  @override
  String get qrcodeTooLongTip =>
      'Este enlace es demasiado largo para un código QR. Usa Copiar enlace.';

  @override
  String get mitmFetchTimeout =>
      'Error de descarga: el servidor tardó demasiado';

  @override
  String get removeCertificateSuccess => 'Certificado quitado';

  @override
  String get ipFlagProxy => 'Proxy';

  @override
  String coreBlockedByPolicyTip(Object code) {
    return 'Windows se negó a ejecutar FlClashCore.exe (error $code). Permite FlClash en Smart App Control, AppLocker o una directiva similar e inténtalo de nuevo.';
  }

  @override
  String get noNetwork => 'Sin red';

  @override
  String get fontSize => 'Tamaño';

  @override
  String get exportCertificate => 'Exportar certificado';

  @override
  String mitmFetchHttp(int status) {
    return 'Error de descarga: el servidor respondió $status';
  }

  @override
  String get mitmChangeOverridesYours => 'Se impone a tu ajuste';

  @override
  String get handshakeMode => 'Modo del protocolo de enlace';

  @override
  String get replaceAll => 'Reemplazar todo';

  @override
  String get downloadBandwidth => 'Ancho de banda de descarga';

  @override
  String addedToLocalProxies(Object name) {
    return '$name añadido a proxies locales';
  }

  @override
  String get systemProxy => 'Proxy del sistema';

  @override
  String get captureByCount => 'Por cantidad';

  @override
  String get tunAuthorizationFailed =>
      'No se pudo autorizar TUN, así que no se usa en esta ejecución.';

  @override
  String backupTooManyFiles(Object count) {
    return 'La copia de seguridad supera el límite de $count archivos';
  }

  @override
  String get httpBodyImage => 'Imagen';

  @override
  String get ruleActionDomainRegexDesc =>
      'Coincide con una expresión regular de dominio';

  @override
  String get tailnetApprovalTitle =>
      'Esperando la aprobación del administrador';

  @override
  String get optional => 'Opcional';

  @override
  String get ruleActionProcessNameWildcardDesc =>
      'Coincide con comodines en el nombre del proceso; solo se admiten * y ?';

  @override
  String get profilesSort => 'Ordenar perfiles';

  @override
  String get certVerifyName => 'Nombre de certificado a verificar';

  @override
  String get keyExpiry => 'Caducidad de la clave';

  @override
  String get requests => 'Solicitudes';

  @override
  String get applied => 'Aplicado';

  @override
  String lastSeenAt(Object time) {
    return 'Visto $time';
  }

  @override
  String get bypassLocalWindowsOnly =>
      'Solo Windows: nombres de host sin punto';

  @override
  String get httpRequests => 'Solicitudes HTTP';

  @override
  String get exitNodes => 'Nodos de salida';

  @override
  String get networkTimeoutError =>
      'Se agotó el tiempo de espera de la solicitud. Comprueba tu red o el proxy e inténtalo de nuevo';

  @override
  String settingsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ajustes',
      one: '1 ajuste',
    );
    return '$_temp0';
  }

  @override
  String get log => 'Registro';

  @override
  String get root => 'Root';

  @override
  String get connectionsDecrypted => 'Descifradas';

  @override
  String get ageEncryptedProfile => 'Perfil cifrado';

  @override
  String mitmCertutilMissing(Object command) {
    return 'Chrome y Firefox tienen sus propios almacenes de certificados, que necesitan certutil: $command';
  }

  @override
  String get resources => 'Recursos';

  @override
  String get backupAndRestore => 'Copia de seguridad y restauración';

  @override
  String get pacScript => 'Script PAC';

  @override
  String get profileNameNullValidationDesc => 'Introduce el nombre del perfil';

  @override
  String get ipSourceIpMismatch => 'IP de salida distinta';

  @override
  String get showPassword => 'Mostrar contraseña';

  @override
  String get responseHeaders => 'Encabezados de respuesta';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get pleaseEnterScriptName => 'Introduce un nombre para el script';

  @override
  String get logsTest => 'Prueba de registros';

  @override
  String exitNodeNamed(Object name) {
    return 'Nodo de salida: $name';
  }

  @override
  String get usageLastMonth => 'Mes pasado';

  @override
  String get fallbackFilterGeositeDesc =>
      'Los dominios de estas categorías GeoSite se resuelven directamente con Fallback.';

  @override
  String get virtualIpv4 => 'IPv4 virtual';

  @override
  String get changeProxyFailedTip =>
      'No se pudo cambiar de proxy; se ha restaurado la selección anterior';

  @override
  String get tailnetSignInAgain =>
      'Es posible que tengas que volver a iniciar sesión.';

  @override
  String get respectRulesDesc =>
      'Respetar reglas requiere un Proxy Server Nameserver.';

  @override
  String get networkSecret => 'Clave de la red';

  @override
  String get memoryCachedLeafCount => 'Certificados finales en caché';

  @override
  String get disclaimerWarrantyTitle => 'Sin garantía';

  @override
  String get memoryJq => 'Árboles de análisis jq';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get tailnetProxy => 'Proxy ascendente';

  @override
  String get matchedRules => 'Reglas aplicadas';

  @override
  String get tailnetThisDevice => 'Este dispositivo';

  @override
  String get disclaimerChangesTitle => 'Cambios en esta declaración';

  @override
  String trafficPeak(Object value) {
    return 'Pico: $value';
  }

  @override
  String get subnetRoutes => 'Rutas de subred';

  @override
  String get backup => 'Copia de seguridad';

  @override
  String get emptyFallback => 'Respaldo si está vacío';

  @override
  String get peers => 'Pares';

  @override
  String get udpTimeoutDesc => 'El tiempo de espera UDP se indica en segundos.';

  @override
  String mitmActionModule(Object module) {
    return 'De $module';
  }

  @override
  String get mitmExcludeHost => 'Excluir del descifrado';

  @override
  String get connectionInfo => 'Información';

  @override
  String get disclaimerUsageTitle => 'Sobre el uso';

  @override
  String get connectionRuleGlobal => 'Modo global';

  @override
  String get ipSourceNoType => 'Sin tipo';

  @override
  String get mitmNetworkRisk =>
      'Mientras está activado, sustituye estos ajustes de red.';

  @override
  String get contentNotEmpty => 'El contenido no puede estar vacío';

  @override
  String get stackTrace => 'Seguimiento de pila';

  @override
  String get disclaimerResponsibilityTitle => 'Tu responsabilidad';

  @override
  String get overrideEntries => 'Entradas de sobrescritura';

  @override
  String get tailnetPeerGone => 'Este dispositivo ya no está disponible.';

  @override
  String get clientMetadata => 'Metadatos del cliente';

  @override
  String get sendFromPhoneConfirmTitle =>
      '¿Importar el enlace enviado desde el teléfono?';

  @override
  String get importFile => 'Importar desde archivo';

  @override
  String get profileSettingsDesc =>
      'Lo que no añadas usa su valor predeterminado.';

  @override
  String get mitmClientRefusedCertificate =>
      'La app rechazó el certificado. Puede que no esté instalado o que la app solo acepte el suyo. Instala el certificado o excluye este host.';

  @override
  String get desc =>
      'Un cliente proxy multiplataforma basado en el núcleo Concord, sencillo de usar, de código abierto y sin anuncios.';

  @override
  String get dnsServer => 'Servidor DNS';

  @override
  String get downloadingUpdate => 'Descargando actualización';

  @override
  String get ruleActionInTypeDesc => 'Coincide con el tipo de entrada';

  @override
  String get ipQualityNormalShort => 'Normal';

  @override
  String get ruleActionUidDesc => 'Coincide con el ID de usuario de Linux';

  @override
  String get memoryProcess => 'Memoria del proceso';

  @override
  String get dnsQueries => 'Consultas DNS';

  @override
  String liveStatusPosition(Object index, Object count) {
    return '$index de $count';
  }

  @override
  String get splitStrategyNotEmpty =>
      'La estrategia de división no puede estar vacía';

  @override
  String get keepAliveIdle => 'Inactividad de keep-alive TCP';

  @override
  String get filledIcons => 'Iconos rellenos';

  @override
  String get torch => 'Linterna';

  @override
  String get httpCapture => 'Captura HTTP';

  @override
  String get softStyle => 'Suave';

  @override
  String get interfaceNameModeClear => 'Ninguna';

  @override
  String get ipTypeResidential => 'Residencial';

  @override
  String get mitmSkipProxies =>
      'Un módulo no puede cambiar proxies ni grupos de proxies';

  @override
  String get mitmSkipSkipVerifyAll =>
      'No se desactiva la verificación de certificados para todos los hosts';

  @override
  String get additionalPrefix => 'Prefijo del nombre';

  @override
  String get noSearchResults => 'No hay resultados';

  @override
  String invalidPolicy(Object target) {
    return '$target no es una política válida';
  }

  @override
  String get ruleActionSrcPortDesc =>
      'Coincide con el rango de puertos de origen';

  @override
  String get sudoPasswordTitle => 'Introduce tu contraseña para sudo';

  @override
  String get accessControlNotAllowDesc =>
      'Las apps seleccionadas quedan excluidas de la VPN';

  @override
  String get mitmScriptRisk =>
      'Sus scripts leen y modifican el tráfico de los hosts que coinciden, incluidas las cookies y los tokens, y pueden enviar sus propias solicitudes. Actívalo solo si confías en su origen. Una vez activado, sus actualizaciones se aplican sin volver a preguntar.';

  @override
  String get serviceComingSoon => 'Próximamente';

  @override
  String get notRunning => 'Detenido';

  @override
  String get connectionEndLocal => 'Cerrada localmente';

  @override
  String get handshake => 'Negociación';

  @override
  String get includeInterfaceDesc =>
      'Una vez definido, las interfaces excluidas dejan de aplicarse.';

  @override
  String get subRule => 'Subregla';

  @override
  String get httpPort => 'Puerto HTTP';

  @override
  String get rulePresetSystemServicesDirect => 'Apple y Microsoft directos';

  @override
  String get extend => 'Extensión';

  @override
  String get ruleActionIpAsnDesc => 'Coincide con el ASN de la IP';

  @override
  String mitmChangeInsert(Object values) {
    return 'Añade $values al principio';
  }

  @override
  String get minPacketSize => 'Tamaño mín. de paquete';

  @override
  String get strictRoute => 'Ruta estricta';

  @override
  String get expectedStatus => 'Estado esperado';

  @override
  String get url => 'URL';

  @override
  String minutesAgoShort(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count min',
    );
    return '$_temp0';
  }

  @override
  String profileDaysLeft(num days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Quedan $days días',
      one: 'Queda 1 día',
    );
    return '$_temp0';
  }

  @override
  String get parsePureIp => 'Analizar IP pura';

  @override
  String get logcat => 'Logcat';

  @override
  String get clientPrivateKey => 'Clave privada del cliente';

  @override
  String get padding => 'Relleno';

  @override
  String get ruleActionRematchNameDesc =>
      'Coincide con el nombre de rematch; separa varios nombres con /';

  @override
  String customIssuesSummary(Object count) {
    return '$count elementos tienen problemas, y aplicar este perfil puede fallar';
  }

  @override
  String get fakeipRange => 'Rango Fake-IP';

  @override
  String get loopback => 'Exención de loopback de UWP';

  @override
  String get autoUpdateInterval => 'Intervalo de actualización automática';

  @override
  String get ruleActionMatchDesc => 'Coincide con todas las solicitudes';

  @override
  String get dataCiphers => 'Cifrados de datos';

  @override
  String get proxyGroupsShort => 'Grupos';

  @override
  String get fallbackFilterIpcidrDesc =>
      'Si Nameserver devuelve una IP de estos rangos, se usa la respuesta de Fallback.';

  @override
  String get skipCertVerify => 'Omitir verificación de certificado';

  @override
  String get pickFromAlbum => 'Elegir del álbum';

  @override
  String get dashboard => 'Panel';

  @override
  String get memoryFakeIpStorageEstimated => 'Almacenamiento Fake-IP (est.)';

  @override
  String get about => 'Acerca de';

  @override
  String get dnsOverrideDesc =>
      'Las entradas añadidas sustituyen el DNS de los perfiles de URL y de archivo.';

  @override
  String get copyResponse => 'Copiar respuesta';

  @override
  String get custom => 'Personalizado';

  @override
  String get copyHost => 'Copiar host';

  @override
  String get connections => 'Conexiones';

  @override
  String get server => 'Servidor';

  @override
  String get exclude => 'Ocultar de aplicaciones recientes';

  @override
  String get icon => 'Icono';

  @override
  String get memoryNat => 'Entradas NAT';

  @override
  String get captureHosts => 'Hosts principales';

  @override
  String get connectionStatsDesc =>
      'Conexiones activas, solicitudes recientes y consultas DNS';

  @override
  String get tailnetInboundTcpReserved => 'Tailscale usa el puerto TCP 1.';

  @override
  String get tailnetOff => 'Desactivado';

  @override
  String portTip(Object label) {
    return '$label debe estar entre 1024 y 49151';
  }

  @override
  String ignoredInbounds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Se ignoraron $count entradas de esta suscripción. Puedes confiar en ella en sus ajustes.',
      one:
          'Se ignoró 1 entrada de esta suscripción. Puedes confiar en ella en sus ajustes.',
    );
    return '$_temp0';
  }

  @override
  String get disableSni => 'Desactivar SNI';

  @override
  String get ageSecretKeyRequiredTip =>
      'Este perfil está cifrado con age y necesita una clave secreta de age para descifrarse';

  @override
  String get privateKey => 'Clave privada';

  @override
  String get trafficUsage => 'Uso de tráfico';

  @override
  String get updateDownloadTest => 'Prueba de descarga de actualización';

  @override
  String get status => 'Estado';

  @override
  String get mitmSkipUnreadable => 'No se puede leer esta línea';

  @override
  String daysAgoShort(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count d',
    );
    return '$_temp0';
  }

  @override
  String get addedRulesAfterScript => 'Antes de las reglas del perfil';

  @override
  String get usageAllApps => 'Todas las aplicaciones';

  @override
  String get infiniteTime => 'No caduca';

  @override
  String get writeToSystemDesc =>
      'Escribir en el sistema no tiene efecto en Android.';

  @override
  String get seconds => 'segundos';

  @override
  String get usedTraffic => 'Tráfico usado';

  @override
  String get minimizeOnExit => 'Minimizar al salir';

  @override
  String get noResolve => 'No resolver IP';

  @override
  String get mitmScriptEvent => 'Evento';

  @override
  String get maxPacketSize => 'Tamaño máx. de paquete';

  @override
  String get logs => 'Registros';

  @override
  String get disclaimerLicenseTitle => 'Licencia de código abierto';

  @override
  String get stop => 'Detener';

  @override
  String get tailnetEmpty => 'No hay otros dispositivos';

  @override
  String get hotkeyManagement => 'Gestión de atajos';

  @override
  String get preview => 'Vista previa';

  @override
  String get mitmTrustUnknown => 'Estado desconocido';

  @override
  String get needsSignIn => 'Requiere iniciar sesión';

  @override
  String get colorStyle => 'Estilo de color';

  @override
  String get vpnPermissionNotGranted =>
      'No se concedió el permiso de VPN. Una VPN siempre activa configurada en otra app también lo impide.';

  @override
  String get configWarnings => 'Advertencias de configuración';

  @override
  String get autoUpdate => 'Actualización automática';

  @override
  String get redirPort => 'Puerto Redir';

  @override
  String get editProxyGroup => 'Editar grupo de proxies';

  @override
  String get ipTypeMobile => 'Red móvil';

  @override
  String get connectionEndReset => 'Restablecida';

  @override
  String get autoLaunch => 'Inicio automático';

  @override
  String get requestTimeout => 'Tiempo de espera de solicitud (ms)';

  @override
  String get undo => 'Deshacer';

  @override
  String get forceRestartCoreAsk => '¿Forzar el reinicio del núcleo?';

  @override
  String get importConfigReplaceTip =>
      'Al importar se reemplazan los grupos de proxies, las reglas y los ajustes que tiene ahora este perfil';

  @override
  String get preferred => 'Preferido';

  @override
  String get cameraPermissionRequired => 'Se requiere permiso de cámara';

  @override
  String get mitmTrustNotInstalled => 'No instalado';

  @override
  String get proxyServerNameserverPolicyDesc =>
      'Los nombres de servidores proxy coincidentes usan el servidor DNS indicado aquí en lugar de Proxy Server Nameserver.';

  @override
  String get intranetIP => 'IP de intranet';

  @override
  String get peerInfo => 'Información del par';

  @override
  String get source => 'Origen';

  @override
  String shareLinkUnreadable(Object link) {
    return 'No se pudo leer ningún proxy de $link';
  }

  @override
  String get ruleActionAndDesc => 'Regla lógica AND';

  @override
  String get extendScript => 'Script de extensión';

  @override
  String get editRule => 'Editar regla';

  @override
  String get updateInstallFailed =>
      'No se pudo instalar la actualización. Puedes descargarla desde la página de la versión.';

  @override
  String get resourcesAdvanced => 'Avanzados';

  @override
  String get forceRestartCore => 'Forzar reinicio';

  @override
  String get direct => 'Directo';

  @override
  String get transport => 'Transporte';

  @override
  String get removeCertificate => 'Quitar certificado';

  @override
  String get mitmSystemStoreRemoveFailed =>
      'No se pudo quitar el certificado de las raíces de confianza del sistema';

  @override
  String get dnsServerFailure => 'Fallo del servidor ascendente';

  @override
  String get stopVpn => 'Deteniendo VPN…';

  @override
  String get maxFailedTimes => 'Máximo de fallos';

  @override
  String get proxyType => 'Tipo de proxy';

  @override
  String get responseBody => 'Cuerpo de la respuesta';

  @override
  String get mitmResourceMissing => 'Aún no descargado';

  @override
  String get singleImport => 'Importar uno';

  @override
  String get processPath => 'Ruta del proceso';

  @override
  String get usageApps => 'Aplicaciones';

  @override
  String mitmModuleReadFailed(Object error) {
    return 'No se pudo leer: $error';
  }

  @override
  String get heartbeatInterval => 'Intervalo de latido (ms)';

  @override
  String get ruleActionIpSuffixDesc => 'Coincide con un rango de sufijo de IP';

  @override
  String get quicVersions => 'Versiones de QUIC';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get basicStrategy => 'Estrategias básicas';

  @override
  String get mapLocal => 'Mapeo local';

  @override
  String serviceFaultsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servicios no se iniciaron',
      one: '1 servicio no se inició',
    );
    return '$_temp0';
  }

  @override
  String get memoryCachedLeafDer => 'Certificados finales (DER)';

  @override
  String get serviceUnsupportedRegion => 'Región no compatible';

  @override
  String get exitNode => 'Nodo de salida';

  @override
  String get back => 'Atrás';

  @override
  String get resourceUpdateInterval => 'Intervalo de actualización automática';

  @override
  String get mitmModuleFileMissing => 'No se encontró el archivo del módulo';

  @override
  String get zhCN => 'Chino simplificado';

  @override
  String get locationPermissionRequired => 'Se requiere permiso de ubicación';

  @override
  String deleteMultipTip(Object label) {
    return '¿Seguro que quieres eliminar los elementos seleccionados ($label)?';
  }

  @override
  String get addFilters => 'Añadir filtros';

  @override
  String get ipScoreBreakdown => 'Desglose de la puntuación';

  @override
  String get mitmEnableTip =>
      'FlClash podrá leer todo lo que se envíe a los hosts descifrados, incluidas cookies y contraseñas.';

  @override
  String get actionMode => 'Cambiar modo';

  @override
  String get changelogPerformance => 'Rendimiento';

  @override
  String get restore => 'Restaurar';

  @override
  String get noRewrittenHttpRequests => 'No hay solicitudes HTTP reescritas';

  @override
  String get start => 'Iniciar';

  @override
  String get excludeFilter => 'Filtro de exclusión';

  @override
  String get defaultNameserverDesc =>
      'Resuelve los nombres de los demás servidores DNS. Solo direcciones IP.';

  @override
  String get autoCheckUpdate => 'Buscar actualizaciones automáticamente';

  @override
  String get installCertificateSuccess => 'Certificado instalado';

  @override
  String get httpTiming => 'Tiempos';

  @override
  String get maximize => 'Maximizar';

  @override
  String get discardChanges => '¿Descartar los cambios?';

  @override
  String get captureByTraffic => 'Por tráfico';

  @override
  String get disclaimerSoftwareTitle => 'Naturaleza del software';

  @override
  String get serviceUnavailable => 'No disponible';

  @override
  String get disableKeepAlive => 'Desactivar keep-alive TCP';

  @override
  String get save => 'Guardar';

  @override
  String get serviceDisallowedIsp => 'ISP no permitido';

  @override
  String get edit => 'Editar';

  @override
  String get outboundIp => 'IP de salida';

  @override
  String get networkHostLookupError =>
      'No se pudo resolver la dirección del servidor. Comprueba que la URL sea correcta y que el DNS funcione';

  @override
  String get externalControllerCorsDesc =>
      'Los paneles web pueden conectarse desde otros sitios.';

  @override
  String get exportLogs => 'Exportar registros';

  @override
  String get autoRun => 'Ejecución automática';

  @override
  String get addOverrideEntry => 'Añadir entrada de sobrescritura';

  @override
  String get connection => 'Conexión';

  @override
  String get enableTailscale => 'Activar Tailscale';

  @override
  String get networkSpeed => 'Velocidad de red';

  @override
  String get unknownNetworkError => 'Error de red desconocido';

  @override
  String get protocolVersion => 'Versión del protocolo';

  @override
  String get disclaimerRestateHint => 'Escribe la declaración anterior';

  @override
  String get disclaimerAcknowledgeLabel =>
      'He leído y entiendo esta declaración';

  @override
  String get monochromeIcon => 'Icono monocromo';

  @override
  String get cancelSelectAll => 'Deseleccionar todo';

  @override
  String get profileTunSettingsDesc =>
      'Tiene prioridad sobre las sobrescrituras de TUN de los ajustes de red.';

  @override
  String get directNameserverDesc =>
      'Resuelve los dominios de las conexiones directas.';

  @override
  String get memoryInfoDesc => 'Memoria que usan la app y el núcleo';

  @override
  String get skipSrcAddress => 'Omitir direcciones de origen';

  @override
  String get ipTypeResidentialShort => 'Hogar';

  @override
  String get running => 'En ejecución';

  @override
  String get uploadBandwidth => 'Ancho de banda de subida';

  @override
  String get httpExportPrivateTitle => 'Contiene datos privados';

  @override
  String get mitmCertificateAndroidReadyTip =>
      'Solo se descifran las apps que confían en certificados de usuario, sobre todo los navegadores.';

  @override
  String get usageYesterday => 'Ayer';

  @override
  String get connectionPath => 'Ruta';

  @override
  String get previousMatch => 'Coincidencia anterior';

  @override
  String get done => 'Hecho';

  @override
  String get controlServer => 'Servidor de control';

  @override
  String trafficTotal(Object value) {
    return 'Total: $value';
  }

  @override
  String get serviceOriginalsOnly => 'Solo originales';

  @override
  String get addProfile => 'Añadir perfil';

  @override
  String get rule => 'Regla';

  @override
  String customIssueMissingDialer(Object name) {
    return 'El proxy de marcación $name no existe';
  }

  @override
  String get ipQualityRiskyShort => 'Riesgo';

  @override
  String get value => 'Valor';

  @override
  String get import => 'Importar';

  @override
  String get changelogFixes => 'Correcciones';

  @override
  String get acceptSubnetRoutes => 'Aceptar rutas de subred';

  @override
  String get memorySiteEstimated => 'GeoSite (est.)';

  @override
  String get mode => 'Modo';

  @override
  String get pleaseUploadValidQrcode => 'Sube un código QR válido';

  @override
  String get connectionClosed => 'Cerrada';

  @override
  String get delayTest => 'Prueba de latencia';

  @override
  String get memoryCapture => 'Capturas';

  @override
  String get traffic => 'Tráfico';

  @override
  String get rulePresetBlockQuic => 'Bloquear QUIC';

  @override
  String get customColor => 'Color personalizado';

  @override
  String get releaseMemoryFailed => 'No se pudo liberar la memoria';

  @override
  String get trustSubscription => 'Confiar en esta suscripción';

  @override
  String proxiesRemovedTip(Object removed) {
    return 'Se eliminarán $removed, incluidos los renombrados. A los perfiles que los usan les faltarán proxies. ¿Aplicar de todos modos?';
  }

  @override
  String get dnsHijackDesc =>
      'Sin esta entrada, TUN secuestra todas las consultas DNS al puerto 53 (any:53).';

  @override
  String get tailnetReceive => 'Recibido';

  @override
  String get rulePresetBlockDot => 'Bloquear DNS sobre TLS';

  @override
  String get dialerProxy => 'Proxy de marcación';

  @override
  String get releaseMemory => 'Liberar memoria';

  @override
  String get clearAll => 'Borrar todo';

  @override
  String get responseCode => 'Código de respuesta';

  @override
  String maxLengthTip(Object label, Object max) {
    return '$label debe tener como máximo $max caracteres';
  }

  @override
  String get connectionsFailed => 'Fallidas';

  @override
  String invalidOfCount(Object invalid, Object total) {
    return '$invalid de $total no válidos';
  }

  @override
  String get serviceAllAvailable => 'Todo disponible';

  @override
  String daysAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count días',
      one: 'hace 1 día',
    );
    return '$_temp0';
  }

  @override
  String get responseBodyReadFailed =>
      'No se pudo leer el cuerpo de la respuesta';

  @override
  String get writeToSystem => 'Escribir en el sistema';

  @override
  String onlineDevices(Object count) {
    return 'En línea $count';
  }

  @override
  String get restart => 'Reiniciar';

  @override
  String get customProfile => 'Personalizado';

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String get mitmModules => 'Módulos';

  @override
  String failedItem(Object label, Object message) {
    return '$label: $message';
  }

  @override
  String customImportSkipped(num count, Object items) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se omitieron $count elementos:',
      one: 'Se omitió 1 elemento:',
    );
    return '$_temp0\n$items';
  }

  @override
  String get unmaximize => 'Restaurar tamaño';

  @override
  String get originalUrl => 'URL original';

  @override
  String get confirmForceCrashCore =>
      '¿Seguro que quieres forzar el fallo del núcleo?';

  @override
  String customIssueMissingProviders(Object names) {
    return 'Estos proveedores de proxies no existen: $names';
  }

  @override
  String get profiles => 'Perfiles';

  @override
  String get additionalSuffix => 'Sufijo del nombre';

  @override
  String failedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos fallaron. Toca para ver',
      one: '1 elemento falló. Toca para ver',
    );
    return '$_temp0';
  }

  @override
  String get dnsCacheCleared => 'Caché DNS borrada';

  @override
  String get language => 'Idioma';

  @override
  String get serviceRestricted => 'Acceso restringido';

  @override
  String get tailnetFailureHint =>
      'Comprueba la conexión de red y la dirección del servidor de control.';

  @override
  String get conditionRows => 'Una por fila, todas las filas';

  @override
  String get rename => 'Renombrar';

  @override
  String conditionShows(String count) {
    return 'Conexiones mostradas: $count';
  }

  @override
  String get batchLinkInputTip => 'Un enlace por línea';

  @override
  String get vpnServiceStartFailed => 'No se pudo iniciar el servicio VPN.';

  @override
  String get ja => 'Japonés';

  @override
  String get memoryRssFile => 'RSS de archivos';

  @override
  String get stopUpdateDownloadDesc => 'Se borra lo ya descargado';

  @override
  String get suspended => 'En pausa';

  @override
  String get mitmFetchTls =>
      'Error de descarga: no se pudo establecer la conexión segura';

  @override
  String get relatedConnections => 'Conexiones relacionadas';

  @override
  String get initFailedTip =>
      'FlClash encontró un error al iniciarse. Si sigue ocurriendo, borrar los datos suele permitir que la app vuelva a iniciarse.';

  @override
  String get statusCode => 'Código de estado';

  @override
  String get decryption => 'Descifrado';

  @override
  String get meshDevices => 'Dispositivos';

  @override
  String get connectionEndFinished => 'Terminada';

  @override
  String get serviceStatus => 'Estado del servicio';

  @override
  String get iconStyle => 'Estilo de icono';

  @override
  String optionalUsesNamed(Object name) {
    return 'Opcional, si no, $name';
  }

  @override
  String get http2 => 'HTTP/2';

  @override
  String get total => 'Total';

  @override
  String get rulePresetBlockLoopback => 'Bloquear bucle del proxy';

  @override
  String get mitmFetchOther => 'Error de descarga';

  @override
  String get forceDomain => 'Forzar dominios';

  @override
  String get confirmExitWindow =>
      '¿Seguro que quieres salir de la ventana actual?';

  @override
  String get paste => 'Pegar';

  @override
  String get alwaysFindProcess => 'Buscar siempre el proceso';

  @override
  String get mitmSkipRelativeData =>
      'El archivo que nombra esta línea no está adjunto; usa una URL o adjúntalo';

  @override
  String get mitmTrustReady => 'De confianza';

  @override
  String get obfsHost => 'Host de ofuscación';

  @override
  String get ruleActionOrDesc => 'Regla lógica OR';

  @override
  String get memoryUdpFlows => 'Flujos UDP';

  @override
  String get core => 'Núcleo';

  @override
  String get checkCertificateDesc =>
      'Con la verificación TLS desactivada, las suscripciones y las copias de seguridad quedan expuestas a ataques de intermediario.';

  @override
  String get ruleActionInUserDesc =>
      'Coincide con el nombre de usuario de entrada; separa varios usuarios con /';

  @override
  String get method => 'Método';

  @override
  String get onlyThisApp => 'Solo esta app';

  @override
  String get ruleActionProcessNameDesc =>
      'Coincide con el nombre del proceso; en Android coincide con el nombre del paquete';

  @override
  String get conditionOr => 'o';

  @override
  String get generalOverrideDesc =>
      'Las entradas añadidas sustituyen el ajuste de cada perfil.';

  @override
  String get copy => 'Copiar';

  @override
  String get failureDns => 'Error de DNS';

  @override
  String get tools => 'Herramientas';

  @override
  String get tailnetInboundPorts => 'Puertos de entrada';

  @override
  String get maxUdpPacketSize => 'Tamaño máx. de paquete UDP retransmitido';

  @override
  String get skipDstAddress => 'Omitir direcciones de destino';

  @override
  String get floating => 'Flotante';

  @override
  String get system => 'Sistema';

  @override
  String invalidSubRule(Object subRule) {
    return '$subRule no es una SUB_RULE válida';
  }

  @override
  String get mitmSkipPolicy => 'La política de esta regla no nombra nada';

  @override
  String get tailnetWatchFailed => 'No se pudo obtener el estado de la red';

  @override
  String get captureRecording => 'Capturando';

  @override
  String get externalControllerSecret => 'Clave del controlador externo';

  @override
  String get updateRestartTip =>
      'JiahaoClash se cerrará para instalar la actualización y se volverá a abrir al terminar.';

  @override
  String get detectionTip =>
      'Depende de una API de terceros; solo con fines informativos';

  @override
  String get mitmSkipNestedRuleSet =>
      'Un conjunto de reglas no puede incluir otro';

  @override
  String get mitmRoutingRules => 'Reglas de enrutamiento';

  @override
  String get memoryNativeHeapReserved => 'Memoria nativa reservada';

  @override
  String get viewHttp => 'Ver HTTP';

  @override
  String get mitmTrustChecking => 'Comprobando…';

  @override
  String get mitmInstallSystemCaTip =>
      'El certificado se añadirá a los certificados de confianza del sistema como el módulo root «FlClash MITM CA». Quien tenga su clave privada podrá descifrar el tráfico HTTPS del dispositivo.';

  @override
  String get mitmAndroidRootDesc =>
      'Sin root, solo se descifran las apps que confían en certificados de usuario.';

  @override
  String get delayFailed => 'Fallido';

  @override
  String get selectSplitStrategy => 'Selecciona una estrategia de división';

  @override
  String get cameraUnavailable => 'Cámara no disponible';

  @override
  String get invalidHostContent => 'Introduce un dominio o una dirección IP';

  @override
  String get ipQualityGood => 'Buena';

  @override
  String get protocol => 'Protocolo';

  @override
  String get tailnetMayInterrupt =>
      'Esto podría interrumpir la conexión actual de Tailscale.';

  @override
  String get remove => 'Quitar';

  @override
  String get liveStatus => 'Estado en vivo';

  @override
  String get cannotSave => 'No se puede guardar';

  @override
  String get mitmResourceOk => 'Descargado';

  @override
  String get externalLink => 'Enlace externo';

  @override
  String get trafficPattern => 'Patrón de tráfico';

  @override
  String get usageAllNodes => 'Todos los nodos';

  @override
  String invalidRuleSet(Object ruleSet) {
    return '$ruleSet no es un conjunto de reglas válido';
  }

  @override
  String get sync => 'Sincronizar';

  @override
  String get pruneCache => 'Depurar caché';

  @override
  String get ruleActionDomainWildcardDesc =>
      'Coincidencia con comodines; solo se admiten * y ?';

  @override
  String get statusExitAddress => 'Comprobación de la IP de salida';

  @override
  String get fallbackDataCipher => 'Cifrado de reserva';

  @override
  String httpConditionShows(String count) {
    return 'Solicitudes mostradas: $count';
  }

  @override
  String get strategy => 'Estrategia';

  @override
  String get response => 'Respuesta';

  @override
  String get mitm => 'MITM';

  @override
  String get mitmNoCertificateTip =>
      'Descifrar HTTPS requiere un certificado raíz que FlClash genera en este dispositivo.';

  @override
  String get mitmRootUntilReboot =>
      'Vuelve a instalar el certificado después de reiniciar el dispositivo.';

  @override
  String get connecting => 'Conectando…';

  @override
  String get ipQualitySources => 'Fuentes';

  @override
  String get obfsMode => 'Modo de ofuscación';

  @override
  String mitmRemoveUserCertificateTip(Object name) {
    return 'Quita $name en Ajustes › Seguridad › Cifrado y credenciales › Credenciales de confianza › Usuario.';
  }

  @override
  String get tailnetConnectingTitle => 'Conectando a Tailscale';

  @override
  String get ruleActionDomainSuffixDesc => 'Coincide con un sufijo de dominio';

  @override
  String networkNotFoundError(Object code) {
    return 'No se encontró nada en esta dirección (HTTP $code). Comprueba que la URL sea correcta';
  }

  @override
  String get more => 'Más';

  @override
  String get keepAliveIntervalDesc => 'Intervalo de keep-alive TCP';

  @override
  String get helperCorruptTip =>
      'El servicio auxiliar (Helper) no está disponible; no se puede activar el modo TUN. Reinstala FlClash para restaurarlo.';

  @override
  String get encryption => 'Cifrado';

  @override
  String get filter => 'Filtro';

  @override
  String mitmExcludeHostTip(Object host) {
    return '¿Dejar de descifrar $host?';
  }

  @override
  String get congestionController => 'Control de congestión TCP';

  @override
  String get inputRuleContent => 'Introduce el contenido de la regla';

  @override
  String get serverIpRefreshInterval =>
      'Intervalo de actualización de la IP del servidor (s)';

  @override
  String get mitmAddLocalFile => 'Añadir un archivo local';

  @override
  String networkRequestFailed(Object detail) {
    return 'Falló la solicitud de red: $detail';
  }

  @override
  String get sendFromPhonePageHint =>
      'Enlace de suscripción o enlace para compartir un proxy';

  @override
  String get excludeUid => 'ID de usuario excluidos';

  @override
  String get settings => 'Ajustes';

  @override
  String get addedRules => 'Reglas añadidas';

  @override
  String usageLargestShown(Object count) {
    return 'Solo se muestran los $count de mayor uso';
  }

  @override
  String get listenRoutingMark => 'Marca de enrutamiento de escucha';

  @override
  String get ipQuality => 'Calidad';

  @override
  String get mitmSkipEvent => 'Este evento no es compatible';

  @override
  String get closingTime => 'Cerrada a las';

  @override
  String get proxyNode => 'Nodo';

  @override
  String mitmSkipVerifyRisk(Object hosts) {
    return 'Al activarlo, deja de verificarse el certificado de los servidores de estos hosts, así que un servidor que se haga pasar por ellos pasará desapercibido: $hosts';
  }

  @override
  String get tailnetInboundPortInvalid =>
      'Introduce puertos del 1 al 65535, separados por comas.';

  @override
  String get statusExitAddressDesc =>
      'Si se desactiva, la tarjeta muestra el tiempo de actividad, el perfil y el modo de salida';

  @override
  String weeksAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count semanas',
      one: 'hace 1 semana',
    );
    return '$_temp0';
  }

  @override
  String get useSystemHosts => 'Usar hosts del sistema';

  @override
  String get mitmScriptDns => 'DNS';

  @override
  String get disclaimerLiabilityContent =>
      'En la máxima medida permitida por la ley aplicable, ni los mantenedores de JiahaoClash ni los autores originales de FlClash ni ningún colaborador serán responsables de daños directos, indirectos, incidentales, especiales, punitivos o consecuentes derivados del uso o de la imposibilidad de usar el Software, incluidos, entre otros, pérdida de datos, daños al dispositivo, fallos de red, interrupción del negocio, pérdida de beneficios o cualquier disputa legal resultante, aunque se les haya advertido de la posibilidad de tales daños.';

  @override
  String get account => 'Cuenta';

  @override
  String get copyAnswers => 'Copiar respuestas';

  @override
  String get light => 'Claro';

  @override
  String get whitelistMode => 'Modo lista blanca';

  @override
  String get requestPath => 'Ruta';

  @override
  String get sniffProtocols => 'Protocolos';

  @override
  String get interfaceName => 'Nombre de interfaz';

  @override
  String get customIssueEmptyName => 'El nombre está vacío';

  @override
  String get noHttpRequests => 'Aún no hay solicitudes';

  @override
  String get includeInterface => 'Interfaces incluidas';

  @override
  String get quickActions => 'Acciones rápidas';

  @override
  String get onlyThisDomain => 'Solo este dominio';

  @override
  String get switchProfile => 'Cambiar de perfil';

  @override
  String get excludeInterface => 'Interfaces excluidas';

  @override
  String get toggle => 'Alternar';

  @override
  String get interfaceNameModeCustom => 'Personalizada';

  @override
  String secondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segundos',
      one: '1 segundo',
    );
    return '$_temp0';
  }

  @override
  String get ruleTextInvalid =>
      'La regla debe empezar con un tipo admitido, por ejemplo DOMAIN,example.com,DIRECT';

  @override
  String get providerUrlTip => 'Solo se admiten proveedores remotos';

  @override
  String get cut => 'Cortar';

  @override
  String get privateKeyPassphrase => 'Frase de contraseña de la clave privada';

  @override
  String get connectionsActive => 'Activas';

  @override
  String get outbound => 'Salida';

  @override
  String get invalidNetworkContent => 'Solo se admite tcp o udp';

  @override
  String groupTimeoutCount(Object count) {
    return '$count sin respuesta';
  }

  @override
  String get changelogBreaking => 'Cambios incompatibles';

  @override
  String get now => 'Ahora';

  @override
  String get mitmSystemStoreFailed =>
      'No se pudo añadir el certificado a las raíces de confianza del sistema';

  @override
  String get httpRequestCleared =>
      'El registro de esta solicitud se ha borrado';

  @override
  String details(Object label) {
    return 'Detalles de $label';
  }

  @override
  String get clearDnsCacheFailed => 'No se pudo borrar la caché DNS';

  @override
  String get textScale => 'Escala del texto';

  @override
  String get respectRules => 'Respetar reglas';

  @override
  String proxiesProfileLabel(Object name, Object count) {
    return '$name y otros ($count proxies)';
  }

  @override
  String mitmChangeReplacedBy(Object module) {
    return 'Lo anula el módulo $module';
  }

  @override
  String get memoryDns => 'Caché DNS principal';

  @override
  String get create => 'Crear';

  @override
  String hotkeyConflictWith(Object action) {
    return 'Ya lo usa “$action”. Al guardar, pasará a este.';
  }

  @override
  String get usageNoTraffic => 'Aún no hay tráfico';

  @override
  String get app => 'App';

  @override
  String get recommendedIcons => 'Sugeridos';

  @override
  String get disclaimerUsageContent =>
      'Cualquier actividad comercial realizada con el Software, incluida la distribución de pago, la venta en paquetes o su uso como parte de un servicio comercial, es ajena a los mantenedores de JiahaoClash y al equipo original de FlClash, que no la respaldan, apoyan ni garantizan.\n\nEres responsable de cumplir las leyes de tu lugar de residencia y asumes las consecuencias de cualquier uso ilícito del Software.';

  @override
  String get ruleActionProcessNameRegexDesc =>
      'Coincide con una expresión regular del nombre del proceso; en Android coincide con el nombre del paquete';

  @override
  String get mitmRemoveInSettings => 'Quitar en Ajustes';

  @override
  String get cacheAlgorithm => 'Algoritmo de caché';

  @override
  String get pingInterval => 'Intervalo de ping (s)';

  @override
  String get resourceUpdateIntervalTip =>
      'El intervalo de actualización automática debe ser mayor que 0';

  @override
  String get destinationGeoIP => 'GeoIP de destino';

  @override
  String get username => 'Usuario';

  @override
  String get multiplexing => 'Multiplexación';

  @override
  String get sniffer => 'Sniffer';

  @override
  String get nameserverPolicyDesc =>
      'Los dominios coincidentes usan el servidor DNS indicado aquí en lugar de Nameserver y Fallback.';

  @override
  String get remoteDestination => 'Destino remoto';

  @override
  String get bypassDomainDesc =>
      'Los dominios excluidos solo se aplican mientras el proxy del sistema esté activado.';

  @override
  String get ipSourceRateLimited => 'Límite de solicitudes';

  @override
  String get project => 'Proyecto';

  @override
  String get tailnetNewLink => 'Obtener otro enlace';

  @override
  String get invalidBackupFile => 'Archivo de copia de seguridad no válido';

  @override
  String get enabled => 'Activado';

  @override
  String get otherContributors => 'Otros colaboradores';

  @override
  String get noLongerRemind => 'No volver a recordármelo';

  @override
  String get connected => 'Conectado';

  @override
  String get disclaimerThirdPartyContent =>
      'Los enlaces de suscripción, los archivos de configuración, los conjuntos de reglas, los scripts, los recursos externos y los enlaces externos los proporcionan terceros. Los desarrolladores no pueden revisar ni garantizar, ni lo hacen, su legalidad, exactitud, seguridad o disponibilidad.\n\nCualquier fuga de datos, pérdida económica, bloqueo de cuenta u otra pérdida causada por contenido de terceros debe resolverse entre tú y el tercero; los desarrolladores no asumen ninguna responsabilidad por ello.';

  @override
  String get logLevel => 'Nivel de registro';

  @override
  String get domain => 'Dominio';

  @override
  String get unnamed => 'Sin nombre';

  @override
  String get requestBodyReadFailed =>
      'No se pudo leer el cuerpo de la solicitud';

  @override
  String get mitmRemoveSystemCertificateTip =>
      'Permite el acceso root a FlClash en tu gestor de root y vuelve a intentarlo, o elimina allí el módulo «FlClash MITM CA» y reinicia.';

  @override
  String get skipDomain => 'Omitir dominios';

  @override
  String get addNodes => 'Añadir nodos';

  @override
  String get requestBody => 'Cuerpo de la solicitud';

  @override
  String get disableUDP => 'Desactivar UDP';

  @override
  String get onDemand => 'Bajo demanda';

  @override
  String get lastUpdated => 'Última actualización';

  @override
  String get obfs => 'Ofuscación';

  @override
  String get yes => 'Sí';

  @override
  String get themeColor => 'Color del tema';

  @override
  String dashboardReplaceCard(Object name) {
    return 'Reemplazar «$name»';
  }

  @override
  String get dnsTimedOut => 'La consulta agotó el tiempo';

  @override
  String get exportSuccess => 'Exportación completada';

  @override
  String closeActiveConnectionsTip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Cerrar las $count conexiones activas?',
      one: '¿Cerrar la conexión activa?',
    );
    return '$_temp0 Las descargas y llamadas en curso pueden cortarse.';
  }

  @override
  String get launchInterruptedTip =>
      'La app se cerró inesperadamente en el último inicio, así que se ha omitido la configuración automática. Puedes iniciarla manualmente.';

  @override
  String secondsAgoShort(Object count) {
    return 'Hace $count s';
  }

  @override
  String get insecureConcurrency => 'Concurrencia insegura';

  @override
  String get localImage => 'Imagen local';

  @override
  String get regenerateCertificateTip =>
      'El nuevo certificado sustituye al actual. Los demás dispositivos que confían en el actual tienen que instalar el nuevo.';

  @override
  String get memoryPrivateCommit => 'Memoria privada comprometida';

  @override
  String get resourcesBasic => 'Básicos';

  @override
  String get timeline => 'Cronología';

  @override
  String get captureQuality => 'Rutas y calidad';

  @override
  String get pureBlackMode => 'Modo negro puro';

  @override
  String ipScoreHits(Object hits, Object total) {
    return '$hits/$total fuentes';
  }

  @override
  String get ageSecretKey => 'Clave secreta de age';

  @override
  String get conditionNotEquals => 'Distinto de';

  @override
  String get pinWindow => 'Fijar ventana';

  @override
  String get general => 'General';

  @override
  String get minimize => 'Minimizar';

  @override
  String customIssueGroupLoop(Object path) {
    return 'Los grupos de proxies se referencian entre sí en bucle: $path';
  }

  @override
  String get matchCase => 'Coincidir mayúsculas y minúsculas';

  @override
  String get unifiedDelay => 'Latencia unificada';

  @override
  String mitmModuleTurnedOffDesc(Object name) {
    return 'Una actualización de $name trajo scripts o cambios de red que no has aceptado';
  }

  @override
  String get disclaimerPrivacyTitle => 'Recopilación de datos y privacidad';

  @override
  String get pluginMode => 'Modo del complemento';

  @override
  String monthsAgoShort(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count m',
    );
    return '$_temp0';
  }

  @override
  String get obfsPassword => 'Contraseña de ofuscación';

  @override
  String get es => 'Español';

  @override
  String hotkeyNeedsModifier(Object modifiers) {
    return 'Incluye al menos una de estas teclas: $modifiers';
  }

  @override
  String get httpBodyText => 'Texto';

  @override
  String get fade => 'Fundido';

  @override
  String get connectionEndCore => 'Cerrada por el Core';

  @override
  String get maxConnectionReceiveWindow => 'Ventana máx. por conexión';

  @override
  String get clipboardExport => 'Exportar al portapapeles';

  @override
  String get disableReuse => 'Desactivar la reutilización de conexiones';

  @override
  String get authentication => 'Autenticación';

  @override
  String get scrollToSelected => 'Ir a la selección';

  @override
  String get actionGlobalMode => 'Modo global';

  @override
  String get conditionNotContains => 'No contiene';

  @override
  String get tight => 'Ajustado';

  @override
  String get captureCount => 'Total';

  @override
  String get file => 'Archivo';

  @override
  String get httpRequestsReadFailed => 'No se pudieron leer las solicitudes';

  @override
  String get list => 'Lista';

  @override
  String get download => 'Descarga';

  @override
  String get fakeipTtl => 'TTL de Fake-IP';

  @override
  String get networkRateLimitedError =>
      'Demasiadas solicitudes (HTTP 429). Espera un momento e inténtalo de nuevo';

  @override
  String get tailnetProxyNoProfile =>
      'Selecciona un perfil para configurar el proxy.';

  @override
  String get mitmResourceFetching => 'Descargando';

  @override
  String get unpinWindow => 'Desfijar ventana';

  @override
  String latestHttpRequest(String request) {
    return 'Última: $request';
  }

  @override
  String get usageNotRecording => 'Sin registrar';

  @override
  String get tailnetRouting => 'Enrutamiento';

  @override
  String get coreStartingDesc => 'Conectando con el núcleo';

  @override
  String get streamReceiveWindow => 'Ventana de recepción por flujo';

  @override
  String get nameserverDesc =>
      'Servidores DNS predeterminados, como 223.5.5.5, tls://1.1.1.1 o https://dns.google/dns-query.';

  @override
  String get importFromLink => 'Importar desde enlace';

  @override
  String get ntpInterval => 'Intervalo de sincronización (minutos)';

  @override
  String get upload => 'Subida';

  @override
  String get blacklistMode => 'Modo lista negra';

  @override
  String get serverIp => 'IP del servidor';

  @override
  String get noFailedConnections => 'No hay conexiones fallidas';

  @override
  String get expireTime => 'Fecha de vencimiento';

  @override
  String get rulePresetBittorrentDirect => 'BitTorrent directo';

  @override
  String get hideThisHost => 'Ocultar este host';

  @override
  String get tailnetTurnOff => '¿Desactivar Tailscale?';

  @override
  String get mitmSkipSetting => 'Este ajuste no es compatible';

  @override
  String get mitmClientSourceTunTip =>
      'Con TUN activado, incluye su dirección para descifrar las apps de este dispositivo.';

  @override
  String get disclaimerLicenseContent =>
      'JiahaoClash es una distribución modificada de FlClash y también está publicada bajo GPL-3.0. Según esa licencia puedes ejecutarlo, estudiarlo, modificarlo y distribuirlo; al distribuir el Software o una versión modificada, debes proporcionar también su código fuente bajo GPL-3.0 y conservar los avisos de derechos de autor originales.\n\nLos componentes de terceros del Software, incluido el núcleo Concord y prism_ui, siguen sus propias licencias. FlClash, Concord y prism_ui son obra de sus respectivos autores; los mantenedores de JiahaoClash no están afiliados a ellos ni los representan. Los problemas derivados de esta versión modificada son ajenos a los autores originales.';

  @override
  String get ipQualityRetry => 'Comprobar de nuevo';

  @override
  String get launchInterrupted => 'El inicio no se completó';

  @override
  String get creationTime => 'Fecha de creación';

  @override
  String get crashDetected => 'Fallo detectado';

  @override
  String mitmModuleRequirementTip(Object requirement) {
    return 'El módulo requiere $requirement, que este dispositivo no cumple; puede que no funcione como se espera.';
  }

  @override
  String get show => 'Mostrar';

  @override
  String rulesCount(num count, Object label) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$label reglas',
      one: '1 regla',
    );
    return '$_temp0';
  }

  @override
  String get sendFromPhonePageSent =>
      'Enviado. Confirma la importación en el otro dispositivo.';

  @override
  String get appProxiesEmpty => 'No hay proxies locales';

  @override
  String lineIssueTip(Object line, Object message) {
    return 'Línea $line: $message';
  }

  @override
  String get httpsDecryption => 'Descifrado HTTPS';

  @override
  String get mitmSkipRuntimeValue =>
      'Esta línea necesita un valor que solo tiene la solicitud en curso';

  @override
  String get usageAppDetail => 'Detalles de la aplicación';

  @override
  String get grid => 'Cuadrícula';

  @override
  String get mitmResourcesFetch => 'Descargar de nuevo';

  @override
  String get actionUpdateProfiles => 'Actualizar perfiles';

  @override
  String get captureRetained => 'En el registro';

  @override
  String get disclaimerPrivacyContent =>
      'El Software no recopila ni sube tus URL de suscripción, los detalles de los nodos, el contenido de las configuraciones, los sitios web visitados, los registros de conexión, el contenido del tráfico ni los registros. Estos datos permanecen en tu dispositivo y los desarrolladores no tienen acceso a ellos.\n\nEl Software solo accede a la red cuando usas una función que lo necesita, como obtener la URL de suscripción que indicaste al actualizar un perfil o conectarse a GitHub al buscar actualizaciones.\n\nEl Software no incluye ningún servicio de analítica ni de informes de fallos en ninguna plataforma.';

  @override
  String get valueSet => 'Configurado';

  @override
  String get strictRouteDesc =>
      'Con IPv6 desactivado, la ruta estricta también bloquea las conexiones IPv6 de este dispositivo.';

  @override
  String get ipTypeBusiness => 'Empresarial';

  @override
  String get noFailedHttpRequests => 'No hay solicitudes HTTP fallidas';

  @override
  String get mitmCertificateExportTip =>
      'Expórtalo y confía en él en los dispositivos que quieras descifrar.';

  @override
  String get noCachedDnsQueries =>
      'No hay consultas DNS respondidas desde la caché';

  @override
  String get fakeipFilter => 'Filtro Fake-IP';

  @override
  String get select => 'Seleccionar';

  @override
  String get ephemeralDevice => 'Dispositivo efímero';

  @override
  String get decryptUntrusted => 'Descifrar sin confianza local';

  @override
  String get usageOffDesc =>
      'Actívalas para registrar el uso por dominio, nodo y más. Los datos se quedan en este dispositivo.';

  @override
  String get changelogFeatures => 'Novedades';

  @override
  String conditionValuesIn(String field) {
    return '$field en la lista';
  }

  @override
  String get pacMode => 'Modo PAC';

  @override
  String get navigationBarStyle => 'Barra inferior';

  @override
  String get headerRewrite => 'Reescritura de cabeceras';

  @override
  String get entries => ' entradas';

  @override
  String get interfaceNameModeFollow => 'Seguir configuración';

  @override
  String get idleSessionTimeout => 'Caducidad de sesiones inactivas (s)';

  @override
  String get totalTraffic => 'Tráfico total';

  @override
  String get textScalePreview => 'Así se verá el texto en la app';

  @override
  String get accessControl => 'Control de acceso';

  @override
  String get followSystem => 'Seguir el sistema';

  @override
  String get disableMtuDiscovery => 'Desactivar el descubrimiento de MTU';

  @override
  String get networkConnectionError =>
      'No se pudo conectar con el servidor. Comprueba tu conexión de red o los ajustes del proxy';

  @override
  String get initiator => 'Origen de la solicitud';

  @override
  String itemsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String urlTip(Object label) {
    return '$label debe ser una URL';
  }

  @override
  String get ru => 'Ruso';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get usageNodeDetail => 'Detalles del nodo';

  @override
  String customIssueInvalidEmptyFallback(Object name) {
    return 'El respaldo si está vacío debe ser un proxy, pero $name no existe o es un grupo de proxies';
  }

  @override
  String get disclaimerResponsibilityContent =>
      'Eres responsable de asegurarte de que el uso del Software sea legal donde vives, y asumes tú solo la responsabilidad legal de todo lo que hagas con él y de sus consecuencias.\n\nLas suscripciones, los nodos y las configuraciones que importas son decisión tuya. Que su origen sea legal, su contenido seguro y su servicio fiable es un asunto entre tú y sus proveedores.';

  @override
  String get memoryFakeIpV4 => 'Fake-IP (IPv4)';

  @override
  String get splitStrategy => 'Estrategia de división';

  @override
  String get autoInclude => 'Incluir automáticamente';

  @override
  String get ui => 'UI';

  @override
  String scriptNotification(Object script, Object text) {
    return 'Script $script\n$text';
  }

  @override
  String get outboundMode => 'Modo de salida';

  @override
  String get fontFamily => 'Familia de fuente';

  @override
  String get httpBodyProtobufGuess =>
      'Leído sin esquema: los tipos de los campos son supuestos.';

  @override
  String get memoryCacheStorageEstimated => 'Caché DNS (est.)';

  @override
  String existsTip(Object label) {
    return '$label ya existe';
  }

  @override
  String get tailnetReconnectTip =>
      'Tailscale se desconectará y volverá a conectarse.';

  @override
  String get cameraPermissionDesc =>
      'Permite el acceso a la cámara en los ajustes del sistema o elige una imagen del álbum.';

  @override
  String get mitmSkipDisabled => 'Desactivado por un argumento';

  @override
  String get intelligentSelected => 'Selección inteligente';

  @override
  String get tailnetUnavailable => 'No disponible';

  @override
  String get disclaimerDesc =>
      'Antes de usar JiahaoClash («el Software»), una versión modificada de FlClash, lee atentamente esta declaración y asegúrate de entenderla. Tocar «Aceptar» significa que has leído y entendido lo que sigue. Si no quieres continuar, toca «Salir».';

  @override
  String batchPreviewTip(Object count, Object skipped) {
    return '$count por añadir, $skipped omitidos por ya existir';
  }

  @override
  String get iconStyleFilled => 'Relleno';

  @override
  String get excludeSrcPort => 'Puertos de origen excluidos';

  @override
  String pingRelayed(Object via) {
    return 'Retransmitido por $via';
  }

  @override
  String get httpWaiting => 'Esperando respuesta';

  @override
  String get mitmSkipManagedCa =>
      'FlClash gestiona el certificado de la CA; un módulo no puede cambiarlo';

  @override
  String get vpnAddressSpace4 => 'IP y DNS (+1) necesitan dos hosts.';

  @override
  String get hotkeyUnavailable =>
      'No registrado; puede que otra app lo esté usando';

  @override
  String get updateChannel => 'Canal de actualización';

  @override
  String get selectRuleSet => 'Selecciona un conjunto de reglas';

  @override
  String get proxyChains => 'Cadena de proxies';

  @override
  String get mitmCertificateLinuxTip =>
      'Los navegadores Flatpak necesitan que importes el certificado exportado a mano.';

  @override
  String get noResolveHostname => 'No resolver nombre de host';

  @override
  String get httpCaptureOff => 'La captura está desactivada';

  @override
  String usageProxyShare(Object percent) {
    return '$percent % por proxy';
  }

  @override
  String get fallbackFilterDomainDesc =>
      'Estos dominios se resuelven directamente con Fallback.';

  @override
  String get mitmTrustNotGenerated => 'No generado';

  @override
  String get mitmScriptRiskTitle => '¿Ejecutar los scripts de este módulo?';

  @override
  String get hideIp => 'Ocultar IP';

  @override
  String get ruleActionRuleSetDesc => 'Hace referencia a un conjunto de reglas';

  @override
  String get tailnetInboundPortsNote =>
      'Los dispositivos de tu tailnet pueden acceder a estos puertos de este dispositivo a través de su dirección de Tailscale.';

  @override
  String mitmRemoveOldCertificateTip(Object name) {
    return 'Quita el certificado antiguo, $name, en Ajustes › Seguridad › Cifrado y credenciales › Credenciales de confianza › Usuario, y después instala el nuevo.';
  }

  @override
  String get conditionTip =>
      'La búsqueda admite la misma forma, como host:github.com -app:chrome.';

  @override
  String get importConfigInvalid =>
      'Este archivo no es una configuración importable';

  @override
  String get httpCaptureLimit => 'Máximo de registros';

  @override
  String get logsAndDiagnostics => 'Registros y diagnóstico';

  @override
  String get columns => 'Columnas';

  @override
  String vpnAddress(Object family) {
    return 'CIDR de $family';
  }

  @override
  String get memoryFakeIpV6 => 'Fake-IP (IPv6)';

  @override
  String get listen => 'Escucha';

  @override
  String get exit => 'Salir';

  @override
  String get definitionNotMap =>
      'La configuración debe ser un mapa YAML con un nombre y un tipo';

  @override
  String get captureHttpMean => 'Media HTTP';

  @override
  String yearsAgoShort(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count a',
    );
    return '$_temp0';
  }

  @override
  String get showMore => 'Expandir';

  @override
  String get pluginPath => 'Ruta del complemento';

  @override
  String get none => 'Ninguno';

  @override
  String get maxConnections => 'Máx. de conexiones';

  @override
  String get ruleSetEmptyTip =>
      'El conjunto de reglas no tiene entradas utilizables';

  @override
  String get captureBlocked => 'Bloqueado';

  @override
  String get httpRewritten => 'Reescritas';

  @override
  String get iconStyleHidden => 'Oculto';

  @override
  String get userKey => 'Clave de usuario';

  @override
  String get ipTypeBusinessShort => 'Oficina';

  @override
  String get tab => 'Pestaña';

  @override
  String get ruleActionIpCidrDesc => 'Coincide con un rango de direcciones IP';

  @override
  String dnsConditionShows(String count) {
    return 'Consultas mostradas: $count';
  }

  @override
  String get mitmAddRejectRule => 'Añadir una regla de rechazo';

  @override
  String get tailnetSend => 'Enviado';

  @override
  String get mitmAttachmentsDesc =>
      'Las líneas hacen referencia a los adjuntos por nombre de archivo, como script-path=a.js.';

  @override
  String get mitmAddMapLocalRule => 'Añadir una regla de mapeo local';

  @override
  String thisDeviceAddress(Object address) {
    return 'Este dispositivo $address';
  }

  @override
  String get defaultText => 'Predeterminado';

  @override
  String get systemApp => 'Apps del sistema';

  @override
  String get publicKey => 'Clave pública';

  @override
  String get includeUid => 'ID de usuario incluidos';

  @override
  String get mitmSkipRequirement =>
      'Este dispositivo no cumple el requisito de esta línea';

  @override
  String get tailnetOfficial => 'Tailscale';

  @override
  String get memoryProviderCount => 'Cantidad de conjuntos de reglas';

  @override
  String get ping => 'Ping';

  @override
  String get stopDownload => 'Detener';

  @override
  String get noActiveConnections => 'No hay conexiones activas';

  @override
  String get dnsMode => 'Modo DNS';

  @override
  String get dnsNoSuchDomain => 'El dominio no existe';

  @override
  String get portConflictTip => 'Introduce un puerto diferente';

  @override
  String get authKey => 'Clave de autenticación';

  @override
  String get copyAsCurl => 'Copiar como cURL';

  @override
  String get transitionWindow => 'Ventana de transición (s)';

  @override
  String get ipScoreClear => 'Sin registros';

  @override
  String get usagePrevious => 'Anterior';

  @override
  String locationPermissionGuide(Object appName) {
    return '1. Abre Ajustes del sistema > Privacidad y seguridad\n2. Elige Servicios de localización\n3. Busca $appName en la lista y márcalo';
  }

  @override
  String get developerModeEnableTip => 'El modo desarrollador está activado.';

  @override
  String get externalControllerCors => 'Permitir acceso de origen cruzado';

  @override
  String get iconStylePlain => 'Simple';

  @override
  String get sendFromPhone => 'Enviar desde el teléfono';

  @override
  String get saturation => 'Saturación';

  @override
  String get hours => 'horas';

  @override
  String get theme => 'Tema';

  @override
  String get httpExportPrivate =>
      'Una solicitud puede llevar cookies, tokens, contraseñas y contenido de formularios. Revisa qué compartes y con quién.';

  @override
  String get actionStart => 'Iniciar/Detener';

  @override
  String get memoryRules => 'Tabla de reglas principal';

  @override
  String get fileIsUpdate =>
      'El archivo se ha modificado. ¿Guardar los cambios?';

  @override
  String get ruleActionNotDesc => 'Regla lógica NOT';

  @override
  String get copySuccess => 'Copiado correctamente';

  @override
  String get duration => 'Duración';

  @override
  String get ko => 'Coreano';

  @override
  String mitmModulesTurnedOffDesc(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Las actualizaciones de $count módulos trajeron scripts o cambios de red que no has aceptado',
    );
    return '$_temp0';
  }

  @override
  String get ruleActionInPortDesc => 'Coincide con el puerto de entrada';

  @override
  String get coreRunningDesc => 'La app está conectada al núcleo';

  @override
  String get color => 'Color';

  @override
  String mitmModuleSystemTip(Object system) {
    return 'Escrito para $system; algunas líneas pueden no coincidir con las apps de este dispositivo.';
  }

  @override
  String get checkUpdate => 'Buscar actualizaciones';

  @override
  String get speed => 'Velocidad';

  @override
  String get send => 'Enviar';

  @override
  String get dnsQueryFields => 'Consulta';

  @override
  String get minutes => 'minutos';

  @override
  String get pingRestartTimeout => 'Tiempo de reinicio sin ping (s)';

  @override
  String get exitFullScreen => 'Salir de pantalla completa';

  @override
  String get exitDefault => 'Predeterminado';

  @override
  String get mitmNewModule => 'Nuevo módulo';

  @override
  String get name => 'Nombre';

  @override
  String get groupCountUnit => 'grupos';

  @override
  String numberRangeTip(Object label, Object min, Object max) {
    return '$label debe estar entre $min y $max';
  }

  @override
  String get needsApproval => 'Pendiente de aprobación';

  @override
  String get internet => 'Internet';

  @override
  String get clientCertificate => 'Certificado de cliente';

  @override
  String get usageOff => 'Las estadísticas de tráfico están desactivadas';

  @override
  String get invalidPortRangeContent =>
      'Introduce un puerto o un rango como 443 u 8000-9000';

  @override
  String get mitmAttachments => 'Adjuntos';

  @override
  String get maxBytesPerPost => 'Máx. de bytes por POST';

  @override
  String get host => 'Host';

  @override
  String get checkUpdateError => 'La app ya está actualizada';

  @override
  String get mitmNetworkChanges => 'Ajustes de red';

  @override
  String invalidVpnAddress(Object family) {
    return 'Introduce una dirección y un prefijo $family válidos.';
  }

  @override
  String get mitmSkipDeviceRule =>
      'Esta regla necesita datos del dispositivo o de la red que FlClash no puede leer';

  @override
  String coreStoppedWithReason(Object reason) {
    return 'La app perdió la conexión con el núcleo: $reason';
  }

  @override
  String get captureMixed => 'Varios';

  @override
  String get tailnetNoExit => 'Sin nodo de salida';

  @override
  String get options => 'Opciones';

  @override
  String get disclaimerRestateMismatch => 'No coincide con la declaración';

  @override
  String customIssueInvalidFilter(Object name, Object message) {
    return '$name no es una expresión regular válida: $message';
  }

  @override
  String get destinationIPASN => 'ASN de la IP de destino';

  @override
  String get tailnetSignInPending => 'Obteniendo el enlace de acceso…';

  @override
  String get updateNotVerified =>
      'No se pudo verificar la actualización descargada.';

  @override
  String get ipFlagTor => 'Tor';

  @override
  String get compact => 'Compacto';

  @override
  String usageShare(Object percent) {
    return '$percent % del total';
  }

  @override
  String httpBodyUndecoded(Object encoding) {
    return 'No se pudo decodificar $encoding, así que se muestran los datos tal como se enviaron.';
  }

  @override
  String get signOutTailscaleTip =>
      'Este dispositivo sale de la tailnet hasta que vuelvas a iniciar sesión.';

  @override
  String get memoryTrend => 'Tendencia';

  @override
  String get restoreSuccess => 'Restauración completada';

  @override
  String get mitmSkipNoSection =>
      'Esta línea no está dentro de ninguna sección';

  @override
  String get interfaceNameMode => 'Interfaz de salida';

  @override
  String get ipTypeHostingShort => 'CPD';

  @override
  String hoursAgoShort(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count h',
    );
    return '$_temp0';
  }

  @override
  String get tailnetBrowser => 'Acceder con el navegador';

  @override
  String get updateReadyTip =>
      'La actualización se descargó. Toca para instalarla.';

  @override
  String get blockQuic => 'Bloquear QUIC';

  @override
  String get dnsFromHosts => 'Desde hosts';

  @override
  String get proxyServerNameserverDesc =>
      'Solo resuelve los nombres de los servidores proxy.';

  @override
  String get memoryDiagnostics => 'Diagnóstico';

  @override
  String get hashByInUser => 'Hash por usuario de entrada';

  @override
  String get ipv6Timeout => 'Tiempo de espera IPv6 (ms)';

  @override
  String get pluginPassword => 'Contraseña del complemento';

  @override
  String get agree => 'Aceptar';

  @override
  String get standard => 'Estándar';

  @override
  String get vpnAddressHint => 'Elige direcciones fuera del rango fake-ip.';

  @override
  String get usageAllDomains => 'Todos los dominios';

  @override
  String get installCertificate => 'Instalar en el sistema';

  @override
  String get mitmModuleRulesDesc =>
      'Se evalúan antes que las reglas del perfil.';

  @override
  String developerAppTitle(Object appName) {
    return '$appName Developer';
  }

  @override
  String geoSkipped(Object name) {
    return '$name ya está actualizado';
  }

  @override
  String get crashTest => 'Prueba de fallo';

  @override
  String get noNetworkApp => 'Apps sin red';

  @override
  String get ruleProviders => 'Proveedores de reglas';

  @override
  String hoursAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count horas',
      one: 'hace 1 hora',
    );
    return '$_temp0';
  }

  @override
  String get content => 'Contenido';

  @override
  String get invalidDscpContent => 'Una marca DSCP no puede superar 63';

  @override
  String get healthCheck => 'Comprobación de estado';

  @override
  String get delete => 'Eliminar';

  @override
  String get arguments => 'Argumentos';

  @override
  String customIssueDialerLoop(Object proxy, Object target) {
    return '$proxy marca a través de $target, que lleva de vuelta a $proxy, por lo que la marcación entra en bucle';
  }

  @override
  String mixedPortReset(Object value, Object port) {
    return 'El puerto mixto no puede ser $value, se restableció a $port';
  }

  @override
  String get disableIcmpForwarding => 'Desactivar reenvío ICMP';

  @override
  String mitmGrpcOverLimit(Object size) {
    return 'Descomprimido supera $size MB; se muestra comprimido';
  }

  @override
  String get lineWrap => 'Ajuste de línea';

  @override
  String get memoryProviderEstimated => 'Conjuntos de reglas (est.)';

  @override
  String get justNow => 'Ahora mismo';

  @override
  String get authenticationSystemProxyDesc =>
      'El proxy del sistema no se aplica mientras la autenticación esté activada.';

  @override
  String get tailnetFailed => 'Error';

  @override
  String get scriptFailed => 'El script falló';

  @override
  String get script => 'Script';

  @override
  String get updatingProfiles => 'Actualizando perfiles';

  @override
  String get coreRunning => 'Núcleo en ejecución';

  @override
  String get ruleActionSrcIpCidrDesc =>
      'Coincide con un rango de direcciones IP de origen';

  @override
  String get initialStreamReceiveWindow => 'Ventana inicial por flujo';

  @override
  String get ipScore => 'Pureza';

  @override
  String invalidProxy(Object proxyName) {
    return '$proxyName no es un proxy válido';
  }

  @override
  String get tailnetReconnect => 'Cambiar y reconectar';

  @override
  String get httpReceiving => 'Recepción';

  @override
  String get exportHar => 'Exportar HAR';

  @override
  String get maxStreamReceiveWindow => 'Ventana máx. por flujo';

  @override
  String get tailscale => 'Tailscale';

  @override
  String get databaseWriteFailedTip =>
      'No se pudo guardar el cambio; se ha revertido';

  @override
  String get timeout => 'Tiempo agotado';

  @override
  String get vpnConfigChangeDetected =>
      'La configuración de la VPN cambió. Toca para reiniciar';

  @override
  String get profileResources => 'Recursos de perfil';

  @override
  String get certificate => 'Certificado';

  @override
  String get error => 'Error';

  @override
  String get httpCaptureNoHosts =>
      'No se registra nada hasta que añadas hosts en Nombre de host.';

  @override
  String get tailnetFailedTitle => 'Tailscale no pudo conectarse';

  @override
  String get ipOrganization => 'Organización';

  @override
  String get httpAnswerRedirect => 'Redirigida';

  @override
  String get httpAnswerScript => 'Respuesta de script';

  @override
  String get ruleActionSubRuleDesc =>
      'Coincide con una subregla; cuidado con los paréntesis';

  @override
  String get ipFlagAbuser => 'Historial de abusos';

  @override
  String get sendFromPhoneTip =>
      'Escanea el código con la cámara del teléfono y pega el enlace en la página que se abre. Ambos dispositivos deben estar en la misma red.';

  @override
  String get keepAliveInterval => 'Intervalo keep-alive (ms)';

  @override
  String get mitmSkipFinalRule =>
      'Las reglas del módulo van primero, así que una regla final ocultaría todas las siguientes';

  @override
  String get mitmModuleRiskTitle => '¿Activar este módulo?';

  @override
  String get update => 'Actualizar';

  @override
  String get nodes => 'Nodos';

  @override
  String get layout => 'Diseño';

  @override
  String get large => 'Grande';

  @override
  String get mixedPort => 'Puerto mixto';

  @override
  String get mitmSkipRule => 'Este tipo de regla no es compatible';

  @override
  String dialerProxyLoopStopped(Object name) {
    return 'La marcación a través de $name lleva de vuelta al proxy que lo usa, por lo que se detuvo la conexión';
  }

  @override
  String get actionRuleMode => 'Modo regla';

  @override
  String get packetEncoding => 'Codificación de paquetes';

  @override
  String get usageNext => 'Siguiente';

  @override
  String get profile => 'Perfil';

  @override
  String get developerMode => 'Modo desarrollador';

  @override
  String get rules => 'Reglas';

  @override
  String get hotkeyNotSet => 'Sin asignar';

  @override
  String get memoryBuffers => 'Búferes compartidos libres';

  @override
  String get answers => 'Respuestas';

  @override
  String get interval => 'Intervalo';

  @override
  String get servicePending => 'Sin comprobar';

  @override
  String monthsAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count meses',
      one: 'hace 1 mes',
    );
    return '$_temp0';
  }

  @override
  String captureRecent(Object count) {
    return 'Últimas conexiones ($count)';
  }

  @override
  String get editProxy => 'Editar proxy';

  @override
  String get keyDirection => 'Dirección de la clave';

  @override
  String get updateFailed => 'Error al actualizar';

  @override
  String get monochromeScheme => 'Monocromo';

  @override
  String get usageTodayNarrow => 'Hoy';

  @override
  String get fakeIpMapping => 'Asignación fake-ip';

  @override
  String crashDetectedTip(Object name) {
    return 'La app no pudo terminar de iniciarse dos veces seguidas, así que se ha deseleccionado el perfil $name. Puedes volver a seleccionarlo.';
  }

  @override
  String get mitmExcluded => 'Excluido';

  @override
  String get hex => 'Hex';

  @override
  String numberTip(Object label) {
    return '$label debe ser un número';
  }

  @override
  String get mitmIgnoredLines => 'Líneas ignoradas';

  @override
  String get forceDomainDesc =>
      'De las conexiones que ya tienen dominio, solo se analizan las de los dominios forzados.';

  @override
  String get hopInterval => 'Intervalo de salto';

  @override
  String deleteTip(Object label) {
    return '¿Seguro que quieres eliminar este elemento ($label)?';
  }

  @override
  String get regex => 'Expresión regular';

  @override
  String get externalController => 'Controlador externo';

  @override
  String get messageTest => 'Prueba de mensaje';

  @override
  String get invalidCidrContent =>
      'Introduce un rango de IP en formato CIDR, como 192.168.0.0/16';

  @override
  String get coreGroup => 'Núcleo';

  @override
  String get locationPermissionDeniedMessage =>
      'Para leer el nombre de la red Wi-Fi se necesita el permiso de ubicación. Actívalo en los ajustes del sistema.';

  @override
  String get ipAsn => 'ASN';

  @override
  String get memoryProgramEstimated => 'Programa de reglas con tabla';

  @override
  String get overview => 'Resumen';

  @override
  String tailnetRouteCount(Object count) {
    return 'Rutas de subred ($count)';
  }

  @override
  String get generateCertificate => 'Generar certificado';

  @override
  String get ipTypeMobileShort => 'Móvil';

  @override
  String get udpTimeout => 'Tiempo de espera UDP';

  @override
  String get copySummary => 'Copiar resumen';

  @override
  String get go => 'Ir';

  @override
  String get ruleTarget => 'Destino de la regla';

  @override
  String get conditionEquals => 'Igual a';

  @override
  String get ipTypeUnknown => 'Tipo desconocido';

  @override
  String get serviceFaults => 'Servicios no iniciados';

  @override
  String get tailnetLoginFailed => 'Error al iniciar sesión';

  @override
  String get portRange => 'Rango de puertos';

  @override
  String get disclaimerLiabilityTitle => 'Limitación de responsabilidad';

  @override
  String get ruleActionSrcIpAsnDesc => 'Coincide con el ASN de la IP de origen';

  @override
  String dnsConditionValuesIn(String field) {
    return '$field en la lista';
  }

  @override
  String get remote => 'Remoto';

  @override
  String get outboundExit => 'Salida';

  @override
  String get ruleActionDstPortDesc =>
      'Coincide con el rango de puertos de destino';

  @override
  String get memoryRssShmem => 'RSS de memoria compartida';

  @override
  String get usageMonth => 'Mes';

  @override
  String get externalControllerDesc =>
      'El controlador externo escucha en el puerto 9090.';

  @override
  String get spectrum => 'Espectro';

  @override
  String networkAccessDeniedError(Object code) {
    return 'El servidor denegó el acceso (HTTP $code). Puede que el enlace haya caducado o que las credenciales sean incorrectas';
  }

  @override
  String get defaultSelected => 'Selección predeterminada';

  @override
  String get startupAndBackground => 'Inicio y segundo plano';

  @override
  String get iconSetsEmptyTip =>
      'Aún no hay conjuntos de iconos. Añádelos en Recursos de perfil personalizado → Conjuntos de iconos';

  @override
  String get udpRelayMode => 'Modo de retransmisión UDP';

  @override
  String get turnOn => 'Activar';

  @override
  String get installedFonts => 'Fuentes instaladas';

  @override
  String get errorDetails => 'Detalles del error';

  @override
  String confirmDeleteProxyGroup(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '¿Eliminar los grupos de proxies seleccionados? También cambiará lo que los usa.',
      one: '¿Eliminar este grupo de proxies? También cambiará lo que lo usa.',
    );
    return '$_temp0';
  }

  @override
  String get proxyProviders => 'Proveedores de proxies';

  @override
  String get dnsHijacking => 'Secuestro de DNS';

  @override
  String get profileHasUpdate =>
      'El perfil se ha modificado. ¿Desactivar la actualización automática?';

  @override
  String get connectionsAll => 'Todas';

  @override
  String get importUrl => 'Importar desde URL';

  @override
  String get memorySiteCount => 'Conjuntos GeoSite';

  @override
  String get clearDataAndExitTip =>
      'Esto elimina todos los perfiles, ajustes y datos locales, y luego cierra la app.';

  @override
  String get ignoreBatteryOptimization => 'Ignorar optimización de batería';

  @override
  String get overrideDestination => 'Sobrescribir destino';

  @override
  String get forwarding => 'Reenvío';

  @override
  String get conditionField => 'Campo';

  @override
  String get ipQualityFailed => 'No se pudo determinar el tipo de IP';

  @override
  String get inbound => 'Entrada';

  @override
  String get existingExits => 'Salidas existentes';

  @override
  String get auto => 'Automático';

  @override
  String get tailnetSettings => 'Ajustes de Tailscale';

  @override
  String get additionalParameters => 'Parámetros adicionales';

  @override
  String get sliders => 'Reguladores';

  @override
  String get tun => 'TUN';

  @override
  String get allowLan => 'Permitir LAN';

  @override
  String get backupFromNewerVersion =>
      'Esta copia de seguridad procede de una versión más reciente de la app. Actualiza la app antes de restaurarla';

  @override
  String get disconnected => 'Desconectado';

  @override
  String get caCertificate => 'Certificado de la CA';

  @override
  String mitmOldSystemCertificateLeftTip(Object name) {
    return 'El certificado antiguo, $name, sigue entre los certificados de confianza del sistema. Permite el acceso root a FlClash en tu gestor de root y vuelve a generarlo, o elimina allí el módulo «FlClash MITM CA» y reinicia.';
  }

  @override
  String mitmMissingStores(Object stores) {
    return 'Aún no está en: $stores';
  }

  @override
  String get tailnetJoinAgain =>
      'Quizá tengas que iniciar sesión o pedir aprobación de nuevo.';

  @override
  String get usageLastWeek => 'Semana pasada';

  @override
  String get resetTip => '¿Seguro que quieres restablecer?';

  @override
  String get fallbackDesc =>
      'Se usan en lugar de Nameserver cuando el filtro de respaldo considera contaminada su respuesta.';

  @override
  String get ruleActionProcessPathRegexDesc =>
      'Coincide con una expresión regular de la ruta del proceso';

  @override
  String get disclaimerWarrantyContent =>
      'El Software se proporciona “tal cual” y “según disponibilidad”, sin garantía de ningún tipo, expresa o implícita, incluidas, entre otras, las garantías de comerciabilidad, idoneidad para un fin concreto, no infracción, disponibilidad ininterrumpida, ausencia de errores o ausencia de vulnerabilidades de seguridad.\n\nLos desarrolladores no garantizan que el Software satisfaga tus necesidades ni que funcione sin interrupciones ni errores.';

  @override
  String get cache => 'Caché';

  @override
  String configWarningsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count advertencias al cargar la configuración',
      one: '1 advertencia al cargar la configuración',
    );
    return '$_temp0';
  }

  @override
  String get copyEnvVar => 'Copiar variables de entorno';

  @override
  String get resetPageChangesTip =>
      'Esta página tiene cambios. ¿Seguro que quieres restablecer?';

  @override
  String get ruleActionGeoipDesc => 'Coincide con el código de país de la IP';

  @override
  String get binaryData => 'Datos binarios';

  @override
  String get captureHitRate => 'En caché';

  @override
  String get size => 'Tamaño';

  @override
  String get ruleEmpty => 'La regla está vacía';

  @override
  String get local => 'Local';

  @override
  String get batchImport => 'Importar en lote';

  @override
  String get closeActiveConnections => 'Cerrar todas las conexiones activas';

  @override
  String get speedStatistics => 'Estadísticas de velocidad';

  @override
  String get usageNodes => 'Nodos';

  @override
  String get appendSystemDns => 'Añadir DNS del sistema';

  @override
  String get tcpOnly => 'Solo TCP';

  @override
  String get sort => 'Ordenar';

  @override
  String get quickEdit => 'Edición rápida';

  @override
  String dnsQueryAskedBy(String initiator) {
    return 'Solicitada por $initiator';
  }

  @override
  String get coreStarting => 'Iniciando núcleo';

  @override
  String get developerNoSystemChanges => 'No modifica los ajustes del sistema';

  @override
  String get autoRunDesc =>
      'La ejecución automática inicia el proxy al abrir la app.';

  @override
  String get shareQrcodeTip =>
      'Escanea con FlClash en otro dispositivo para importar.';

  @override
  String get other => 'Otros';

  @override
  String proxiesCount(num count, Object label) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$label proxies',
      one: '1 proxy',
    );
    return '$_temp0';
  }

  @override
  String get dashboardAddableSection => 'Disponibles para añadir';

  @override
  String get changelogReverts => 'Reversiones';

  @override
  String get routeExcludeAddress => 'Direcciones excluidas de la ruta';

  @override
  String get rulePresetLanDirect => 'LAN directa';

  @override
  String get faultPermissionDenied => 'Permiso denegado.';

  @override
  String get usageProxy => 'Proxy';

  @override
  String get preSharedKey => 'Clave precompartida';

  @override
  String get faultAddressNotAvailable =>
      'La dirección no existe en este dispositivo.';

  @override
  String get memoryCardSettings => 'Ajustes de la tarjeta de memoria';

  @override
  String emptyTip(Object label) {
    return '$label no puede estar vacío';
  }

  @override
  String get ultra => 'Ultra';

  @override
  String get slide => 'Deslizar';

  @override
  String get init => 'Inicio';

  @override
  String customIssueReservedName(Object name) {
    return '$name es un nombre de política integrada y no se puede usar aquí';
  }

  @override
  String get ipScoreUnavailable => 'Sin puntuación';

  @override
  String get mitmInstallUserCaTip =>
      'Sin root solo puede ser un certificado de usuario. Solo se descifran las apps que confían en certificados de usuario, sobre todo los navegadores; las demás fallan en los hosts que indiques.';

  @override
  String get mitmTrustUntrusted => 'Sin confianza completa';

  @override
  String get optionalUsesOfficialControl =>
      'Opcional, si no, Tailscale oficial';

  @override
  String get serviceCheckAll => 'Comprobar todo';

  @override
  String get specialProxy => 'Proxy especial';

  @override
  String get ipVersion => 'Versión de IP';

  @override
  String get tailnetNoCandidates => 'No hay dispositivos disponibles';

  @override
  String get minPostInterval => 'Intervalo mín. entre POST (ms)';

  @override
  String get statusStyleClassic => 'Clásico';

  @override
  String get useHosts => 'Usar hosts';

  @override
  String get iconUrl => 'URL del icono';

  @override
  String get label => 'Etiqueta';

  @override
  String get serviceShownOnDashboard => 'Se muestra en el panel';

  @override
  String get mitmRootPendingReboot =>
      'El certificado se aplicará después de reiniciar el dispositivo.';

  @override
  String get memoryQuickJs => 'Cuota de QuickJS';

  @override
  String get copyLink => 'Copiar enlace';

  @override
  String get result => 'Resultado';

  @override
  String get handshakeTimeout => 'Tiempo de espera del protocolo de enlace (s)';

  @override
  String get usageDay => 'Día';

  @override
  String get initialConnectionReceiveWindow => 'Ventana inicial por conexión';

  @override
  String get disclaimerChangesContent =>
      'Esta declaración puede revisarse en versiones posteriores; cada versión incluye la que le corresponde.';

  @override
  String get mitmModule => 'Módulo';

  @override
  String get invalidListenContent =>
      'Introduce una dirección y un puerto, como 0.0.0.0:1053';

  @override
  String get coreBlockedBySmartAppControlTip =>
      'Smart App Control de Windows bloqueó FlClashCore.exe porque no está firmado. Abre Seguridad de Windows → Control de aplicaciones y navegador → Configuración de Smart App Control, elige Desactivado y vuelve a iniciar FlClash. Smart App Control no se puede volver a activar sin reinstalar Windows.';

  @override
  String configWarningNodes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodos',
      one: '1 nodo',
    );
    return '$_temp0';
  }

  @override
  String get showNotificationStopAction =>
      'Botón de detener en la notificación';

  @override
  String processUid(int uid) {
    return 'UID $uid';
  }

  @override
  String get captureFailures => 'Conexiones fallidas';

  @override
  String get hostKey => 'Claves de host';

  @override
  String customIssueDuplicateName(Object name) {
    return 'El nombre $name ya lo usa otro proxy o grupo de proxies';
  }

  @override
  String singleValueTip(Object label) {
    return '$label debe ser un solo elemento';
  }

  @override
  String get addToLocalProxies => 'Añadir a proxies locales';

  @override
  String transportHeaders(Object transport) {
    return 'Encabezados $transport';
  }

  @override
  String profileExpiresIn(Object date, num days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'quedan $days días',
      one: 'queda 1 día',
    );
    return 'Vence el $date, $_temp0';
  }

  @override
  String get startVpn => 'Iniciando VPN…';

  @override
  String get saveChanges => '¿Guardar los cambios?';

  @override
  String get mitmModulesTurnedOff => 'Módulos desactivados';

  @override
  String get memoryStale =>
      'Error al actualizar. Se muestra la última lectura.';

  @override
  String get disclaimerAcceptContent =>
      'Esta declaración explica la naturaleza, los riesgos y las responsabilidades del uso del Software. No es un término adicional a la GPL-3.0 ni limita ninguno de los derechos que esa licencia te otorga, incluidos los de ejecutar, copiar, modificar y distribuir el Software. Si ambas difieren, prevalece la GPL-3.0.';

  @override
  String get noFailedDnsQueries => 'No hay consultas DNS fallidas';

  @override
  String get tunOverrideDesc =>
      'Las entradas añadidas sustituyen las de todos los perfiles; las de un perfil personalizado tienen prioridad.';

  @override
  String get onlyStatisticsProxy => 'Contar solo el tráfico del proxy';

  @override
  String get actionDelayTest => 'Probar la latencia de todos';

  @override
  String get serviceAvailable => 'Disponible';

  @override
  String get captureLive => 'Conexiones activas';

  @override
  String get contentKind => 'Tipo';

  @override
  String get tailnetConnectedTitle => 'Tailscale conectado';

  @override
  String get clipboardNoPackageNames =>
      'No hay nombres de paquete válidos en el portapapeles';

  @override
  String get memoryScriptNetwork => 'Scripts y red';

  @override
  String get routingMark => 'Marca de enrutamiento';

  @override
  String get serviceBlocked => 'Bloqueado';

  @override
  String get updateChannelPre => 'Versión preliminar';

  @override
  String get plugin => 'Complemento';

  @override
  String get currentOutboundDesc =>
      'Contiene el botón de inicio y no se puede quitar';

  @override
  String get mitmSkipScriptType => 'Este tipo de script no es compatible';

  @override
  String get ipQualityGoodShort => 'Buena';

  @override
  String get protocolParam => 'Parámetro del protocolo';

  @override
  String get sendFromPhonePageTitle => 'Enviar un enlace a FlClash';

  @override
  String portValue(Object port) {
    return 'Puerto $port';
  }

  @override
  String get liveConnections => 'Conexiones activas';

  @override
  String get nextMatch => 'Coincidencia siguiente';

  @override
  String get hostname => 'Nombre de host';

  @override
  String get memoryCacheEntries => 'Entradas de caché DNS';

  @override
  String mitmChangeAppend(Object values) {
    return 'Añade $values';
  }

  @override
  String get captureSuccessRate => 'Éxito';

  @override
  String get meshTunOffNote =>
      'Sin TUN, solo las apps que usan el proxy acceden a esta red.';

  @override
  String get ruleListInvalid =>
      'Las reglas deben ser una lista YAML con una regla por elemento, por ejemplo - DOMAIN,example.com,DIRECT';

  @override
  String get qrcode => 'Código QR';

  @override
  String get rulePresetBlockStun => 'Bloquear STUN';

  @override
  String get copyRequest => 'Copiar solicitud';

  @override
  String get matchSourceIp => 'Coincidir con IP de origen';

  @override
  String nullTip(Object label) {
    return 'Aún no hay ningún elemento ($label)';
  }

  @override
  String get rematchName => 'Nombre de reevaluación';

  @override
  String get statusStyleBloom => 'Floración';

  @override
  String get upstream => 'Servidor ascendente';

  @override
  String get nonTextProviderFile =>
      'Este recurso externo no es un archivo de texto';

  @override
  String get failureHandshake => 'Error de negociación';

  @override
  String get faultAddressInUse => 'La dirección ya está en uso.';

  @override
  String get meshExitNodeNote =>
      'El nodo de salida solo se usa para el tráfico que las reglas o grupos envían a TAILSCALE.';

  @override
  String get mitmSkipCondition => 'Esta condición no se puede comprobar';

  @override
  String get addSettingEntry => 'Añadir ajuste';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get retry => 'Reintentar';

  @override
  String get networkTlsError =>
      'Falló la conexión segura. Puede que el certificado del servidor no sea válido o que la conexión esté siendo interceptada';

  @override
  String get unknown => 'Desconocido';

  @override
  String get en => 'Inglés';

  @override
  String minutesAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count minutos',
      one: 'hace 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get mitmDecryptHost => 'Descifrar este host';

  @override
  String get networkName => 'Nombre de la red';

  @override
  String get captureDnsMean => 'Media DNS';

  @override
  String get basicInfo => 'Información básica';

  @override
  String get pressKeyboard => 'Pulsa una combinación de teclas';

  @override
  String get clipboardImport => 'Importar desde el portapapeles';

  @override
  String get requestHeaders => 'Encabezados de solicitud';

  @override
  String networkBadResponseError(Object code) {
    return 'El servidor rechazó la solicitud (HTTP $code)';
  }

  @override
  String get ipFlagVpn => 'VPN';

  @override
  String get mitmResources => 'Archivos remotos';

  @override
  String get actionView => 'Mostrar/Ocultar';

  @override
  String get hideFromList => 'Ocultar de la lista';

  @override
  String customIssueMissingProxies(Object names) {
    return 'Estos proxies o políticas no existen: $names';
  }

  @override
  String get memoryRecordEstimated => 'Registros de conexión (est.)';

  @override
  String get sidebar => 'Barra lateral';

  @override
  String get runtimeConfig => 'Configuración de ejecución';

  @override
  String get testingDelay => 'Comprobando la latencia';

  @override
  String networkServerError(Object code) {
    return 'El servidor tuvo un problema (HTTP $code). Inténtalo de nuevo más tarde';
  }

  @override
  String clearDataFailed(Object detail) {
    return 'No se pudieron borrar los datos: $detail';
  }

  @override
  String get global => 'Global';

  @override
  String get token => 'Token';

  @override
  String get forceDnsMapping => 'Forzar mapeo DNS';

  @override
  String get memoryPhysicalFootprint => 'Huella física';

  @override
  String get clientSourceAddress => 'Direcciones de clientes';

  @override
  String get connectionRuleNone => 'Sin regla';

  @override
  String onlineOfTotal(Object online, Object total) {
    return '$online/$total en línea';
  }

  @override
  String get disclaimerRestateTip =>
      'Para confirmar que lo entiendes, escribe la siguiente declaración completa en el campo de abajo:';

  @override
  String get accessControlDisabledDesc =>
      'El control de acceso de apps está desactivado';

  @override
  String mitmChangeReplace(Object values) {
    return 'Se sustituye por $values';
  }

  @override
  String get usageToday => 'Hoy';

  @override
  String get disclaimerNoServiceStatement =>
      'El Software en sí no proporciona ningún servidor proxy, nodo, suscripción ni servicio de acceso a la red, y no mantiene ninguna relación de asociación, representación ni garantía con ningún proveedor de dichos servicios.';

  @override
  String get proxyGroupEmpty => 'El grupo de proxies está vacío';

  @override
  String get link => 'Enlace';

  @override
  String get sendFromPhoneNoNetwork =>
      'Este dispositivo no está conectado a una red local';

  @override
  String mitmUntrustedStores(Object stores) {
    return 'Instalado pero sin confianza en: $stores';
  }

  @override
  String get mitmFetchDns =>
      'Error de descarga: no se pudo resolver el nombre del host';

  @override
  String get tolerance => 'Tolerancia';

  @override
  String get addProxyGroup => 'Añadir grupo de proxies';

  @override
  String get regexReplace => 'Reemplazo por regex';

  @override
  String get installedAppsPermissionRequired =>
      'Se requiere permiso de lista de apps';

  @override
  String get cipher => 'Cifrado';

  @override
  String get filters => 'Filtros';

  @override
  String groupCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grupos',
      one: '1 grupo',
    );
    return '$_temp0';
  }

  @override
  String get fakeipFilterMode => 'Modo de filtro Fake-IP';

  @override
  String get minStreams => 'Mín. de flujos';

  @override
  String get disclaimerAcceptTitle =>
      'Relación con la licencia de código abierto';

  @override
  String get ports => 'Puertos';

  @override
  String get copyAsBase64 => 'Copiar como Base64';

  @override
  String offlineDevices(Object count) {
    return 'Desconectados $count';
  }

  @override
  String customIssueCoreRejected(Object message) {
    return 'El núcleo no puede interpretar este proxy: $message';
  }

  @override
  String get dnsBlockedByRule => 'Bloqueada por una regla';

  @override
  String get statusDesc =>
      'Si está desactivado, se usa la configuración de DNS integrada y los ajustes de abajo no se aplican.';

  @override
  String get bypassDomain => 'Dominios excluidos';

  @override
  String get profileUrlInvalidValidationDesc =>
      'Introduce una URL de perfil válida';

  @override
  String get mitmModuleHostsUnread =>
      'No se pudieron leer los hosts de este módulo';

  @override
  String get close => 'Cerrar';

  @override
  String get listenRoutingMarkDesc =>
      'La marca de enrutamiento de escucha solo funciona en Linux.';

  @override
  String get memoryJsSlots => 'Cupos de QuickJS';

  @override
  String tailnetSavedExit(Object name) {
    return 'Salida guardada: $name';
  }

  @override
  String get disclaimerRestateTitle => 'Repite la declaración';

  @override
  String get clearData => 'Borrar datos';

  @override
  String mitmDecryptHostTip(Object host) {
    return '¿Añadir $host a la lista de nombres de host? FlClash podrá leer lo que se le envíe, incluidas cookies y contraseñas.';
  }

  @override
  String get tailnetExitOption => 'Posible salida';

  @override
  String get stopUpdateDownloadTip =>
      '¿Detener la descarga de la actualización?';

  @override
  String get confirm => 'Confirmar';

  @override
  String get reset => 'Restablecer';

  @override
  String get mitmSkipAppOnly =>
      'Es una función propia de la app original que FlClash no tiene';

  @override
  String get clipboardWriteFailed =>
      'No se pudo copiar al portapapeles. Puede que la selección sea demasiado grande';

  @override
  String get disclaimerSoftwareContent =>
      'JiahaoClash es una versión modificada no oficial del proyecto de código abierto FlClash, basada en el núcleo Concord y la biblioteca de interfaz prism_ui. Se limita a herramientas locales: gestión de configuraciones, enrutamiento por reglas, reenvío de tráfico, temas personalizados y actualizaciones en vivo en Android.';

  @override
  String get memoryReleased => 'Se solicitó liberar memoria';

  @override
  String get mitmSkipReflect =>
      'FlClash no puede devolver los paquetes a su remitente';

  @override
  String get invalidRangeContent =>
      'Introduce números o rangos como 80 u 8000-9000, separados por /';

  @override
  String get socksPort => 'Puerto SOCKS';

  @override
  String get hotkeyDesc =>
      'Toca una acción para grabar su combinación de teclas. Funciona incluso con la ventana oculta.';

  @override
  String connectionRuleIndex(Object number) {
    return 'n.º $number';
  }

  @override
  String get memoryRssAnon => 'RSS anónima';

  @override
  String get goDownload => 'Descargar';

  @override
  String get captureThroughput => 'Velocidad';

  @override
  String get appAccessControl => 'Control de acceso de apps';

  @override
  String get hideTimeoutProxies => 'Ocultar proxies sin respuesta';

  @override
  String get coreStopped => 'Núcleo detenido';

  @override
  String get mitmCannotRemove => 'No se puede quitar';

  @override
  String get customIssueNoProxySource =>
      'No hay proxies ni proveedores de proxies seleccionados';

  @override
  String get routeAddress => 'Direcciones de ruta';

  @override
  String get key => 'Clave';

  @override
  String get memoryCoreNotRunning => 'El núcleo no se está ejecutando';

  @override
  String usageAllDay(Object period) {
    return '$period, todo el día';
  }

  @override
  String get ruleActionProcessPathWildcardDesc =>
      'Coincide con comodines en la ruta del proceso; solo se admiten * y ?';

  @override
  String get showLess => 'Contraer';

  @override
  String get usageOffNotice => 'El tráfico nuevo no se registra';

  @override
  String get recentRequests => 'Solicitudes recientes';

  @override
  String get notSignedIn => 'Sin sesión';

  @override
  String get updateFileMissing =>
      'La versión no incluye el archivo de actualización. Descárgalo desde la página de la versión.';

  @override
  String get inProgress => 'En curso';

  @override
  String get updateInstallPermissionRequired => 'Se necesita un permiso';

  @override
  String get memoryAsnSource => 'Tamaño de la fuente ASN';

  @override
  String get ipQualityNormal => 'Normal';

  @override
  String get installedAppsPermissionDeniedMessage =>
      'Se denegó el permiso de lista de apps. Actívalo en los ajustes del sistema.';

  @override
  String get maxDatagramFrameSize => 'Tamaño máx. de trama de datagrama';

  @override
  String get serviceManage => 'Gestionar servicios';

  @override
  String memoryReleasedSize(Object size) {
    return 'Se observó una disminución de $size';
  }

  @override
  String invalidProxyProvider(Object providerName) {
    return '$providerName no es un proveedor de proxies válido';
  }

  @override
  String get failureUnreachable => 'Inalcanzable';

  @override
  String get pluginUsername => 'Usuario del complemento';

  @override
  String get settingEntries => 'ajustes';

  @override
  String yearsAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count años',
      one: 'hace 1 año',
    );
    return '$_temp0';
  }

  @override
  String get ruleSet => 'Conjunto de reglas';

  @override
  String get mitmSkipRequirementUnreadable =>
      'No se puede determinar si se cumple el requisito de esta línea';

  @override
  String get tailnetStartHint =>
      'Se conectará automáticamente cuando se inicie FlClash.';

  @override
  String get conditionContains => 'Contiene';

  @override
  String get hidePassword => 'Ocultar contraseña';

  @override
  String get maxOpenStreams => 'Máx. de flujos abiertos';

  @override
  String get tailnetSuspendedDesc =>
      'Se conectará automáticamente cuando FlClash deje de estar en pausa.';

  @override
  String get target => 'Destino';

  @override
  String get tailnetSignInDesc =>
      'Se conecta al terminar de iniciar sesión en el navegador.';

  @override
  String get httpBodyTruncated =>
      'Solo se registró el comienzo de este cuerpo.';

  @override
  String get tailnetViewStatus => 'Ver el estado de Tailscale';

  @override
  String get initiatorShort => 'De';

  @override
  String sectionsInEffect(Object count) {
    return '$count en vigor';
  }

  @override
  String get statusCardSettings => 'Ajustes de la tarjeta de estado';

  @override
  String get connectionEndRemote => 'Cerrada por el remoto';

  @override
  String get disclaimerAcknowledgeTitle => 'Confirma la declaración';

  @override
  String viewAllInApp(Object count) {
    return 'Ver todo en la app ($count en total)';
  }

  @override
  String get updateChannelStable => 'Estable';

  @override
  String get memoryJqSlots => 'Cupos de jq';

  @override
  String get generate => 'Generar';

  @override
  String get compatible => 'Modo de compatibilidad';

  @override
  String get requestBodyMock => 'Sustitución del cuerpo de la solicitud';

  @override
  String get dnsServerWholeDesc =>
      'Este formato no se puede separar en campos. Se guarda tal cual.';

  @override
  String get onDemandRun => 'Ejecutar';

  @override
  String get notInEffect => 'Inactivo';

  @override
  String get landing => 'Proxy de salida';

  @override
  String get mcpChangedMeanwhile => 'El contenido ya había cambiado';

  @override
  String get asnNotDownloaded =>
      'Sin descargar. Se descarga automáticamente cuando una regla usa ASN';

  @override
  String get mitmEditModuleUrl => 'Editar URL';

  @override
  String get dnsExitUnusable => 'El nombre contiene & o =, y no sirve en DNS';

  @override
  String get regenerateToken => 'Regenerar token';

  @override
  String selectedBackups(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seleccionadas',
      one: '$count seleccionada',
    );
    return '$_temp0';
  }

  @override
  String get restoreContent => 'Qué restaurar';

  @override
  String get mitmModuleUrl => 'URL de suscripción';

  @override
  String get profileProxiesSharedTip => 'Quitar uno solo afecta a este perfil.';

  @override
  String get generalOverrideTitle => 'Sobrescritura';

  @override
  String mcpAddresses(Object count) {
    return 'Direcciones: $count';
  }

  @override
  String get mcpTopTools => 'Herramientas más usadas';

  @override
  String get lookupPaste => 'Pegar y consultar';

  @override
  String get mcpWrongTokenNote =>
      'Las solicitudes con un token incorrecto se rechazan y no cuentan como llamadas.';

  @override
  String get corePausedDesc => 'Esta red está en pausa. Se reanuda al salir';

  @override
  String get mcpOpenUp =>
      'Solo pueden conectarse las aplicaciones de este dispositivo. Para usarlo desde un ordenador, activa antes «Permitir el acceso desde la LAN» o «Permitir el acceso desde Tailscale».';

  @override
  String get mcpWrongArguments => 'Argumentos incorrectos';

  @override
  String get restoreAllDesc => 'Perfiles y ajustes de la aplicación';

  @override
  String get tailnetSignInWithKey => 'Iniciar sesión con la clave';

  @override
  String landingPairedWith(Object name) {
    return 'Ya asociado a $name';
  }

  @override
  String get onDemandDesc =>
      'Se ejecuta o se pausa según la red a la que te conectes.';

  @override
  String get dnsNoServersDesc =>
      'Si no se añade ninguno, se usan los servidores propios del núcleo.';

  @override
  String get mcpPermissionDenied =>
      'Sin el permiso Dispositivos cercanos, los demás dispositivos no pueden conectarse.';

  @override
  String get dnsOtherDomains => 'Otros dominios';

  @override
  String get mcpNotAccepted => 'No superó la comprobación';

  @override
  String mcpAddTo(Object client) {
    return '2. Añadir a $client';
  }

  @override
  String get signOutTailscaleKeyKept =>
      'La clave de autenticación se conserva.';

  @override
  String get lookupNeedSeparator => ', ';

  @override
  String get restoreBackup => 'Restaurar copia';

  @override
  String get systemProxyPendingDesc =>
      'Cambiando los ajustes de red del sistema';

  @override
  String get undecryptedCut =>
      'La negociación con el servidor no se completó, así que la conexión se transmitió sin descifrar.';

  @override
  String confirmDeleteProxyProvider(Object name) {
    return '¿Eliminar «$name»? También cambiará lo que lo usa.';
  }

  @override
  String landingFrontBroken(Object name) {
    return 'El ascendente de $name está roto';
  }

  @override
  String lastBackupTime(Object time) {
    return 'Última copia: $time';
  }

  @override
  String get landingVia => 'Ascendente';

  @override
  String get landingFromProfile => 'De la suscripción';

  @override
  String portNotOpened(Object port) {
    return 'No se pudo abrir el puerto $port. Elige otro.';
  }

  @override
  String dnsServersCount(Object first, Object count) {
    return '$first y otros ($count)';
  }

  @override
  String get mcpLocalNote =>
      'Solo pueden conectarse las aplicaciones de este dispositivo.';

  @override
  String get keepRunning => 'Seguir ejecutando';

  @override
  String get webDavFull => 'No queda espacio en el servidor';

  @override
  String get privacy => 'Privacidad';

  @override
  String get undecryptedNotHttp =>
      'No se reconoció HTTPS ni HTTP que se pueda descifrar, así que la conexión se transmitió sin descifrar.';

  @override
  String get appsThrough => 'Apps';

  @override
  String get settingsNotSaved => 'Los ajustes no se han guardado';

  @override
  String ruleOptionUnsupported(Object option) {
    return 'La opción $option no es compatible';
  }

  @override
  String get mcpTools => 'Herramientas';

  @override
  String mitmOhosInstallSteps(Object fileName) {
    return '1. Guarda $fileName donde puedas encontrarlo.\n2. Se abre la página de certificados del sistema. Toca Certificado de CA y confirma; si pide un archivo, elige ese.';
  }

  @override
  String get webDavUnsupported =>
      'El servidor no admite WebDAV en esta dirección';

  @override
  String get downloadWithoutConfigTip =>
      'El perfil actual no está en uso, así que por ahora no se puede descargar nada. Corrígelo o cambia de perfil primero';

  @override
  String get dnsFollowRules => 'Según las reglas';

  @override
  String get landingLoop => 'Vuelve a sí mismo';

  @override
  String get lookupInvalid => 'No se puede consultar';

  @override
  String get webDavWrongAddress => 'No hay nada en esta dirección. Compruébala';

  @override
  String get mcpCallsTotal => 'Total de llamadas';

  @override
  String get cliReopenTerminal => 'Abre una terminal nueva para usarlo.';

  @override
  String get landingRefused => 'Las conexiones se rechazan, nunca van directas';

  @override
  String get mitmAllFiles => 'Todos los archivos';

  @override
  String get lookupNeedInbound => 'la entrada';

  @override
  String get onDemandPause => 'Pausar';

  @override
  String lacksSubRule(Object name) {
    return 'No hay subregla $name';
  }

  @override
  String get installed => 'Instalado';

  @override
  String get lookupUnknownTip =>
      'Estas reglas están antes, pero solo una conexión real permite evaluarlas. El resultado supone que ninguna coincide.';

  @override
  String get lookupInvalidTip => 'Introduce un dominio, una IP o una URL';

  @override
  String get readFailed => 'Error de lectura';

  @override
  String get copyToken => 'Copiar el token';

  @override
  String get allAddedProxyProviders =>
      'Todos los proveedores de proxies añadidos';

  @override
  String get landingViewPath => 'Ver la ruta';

  @override
  String get lookupNoAddress => 'Sin direcciones';

  @override
  String get restoreReplacesDesc =>
      'Los perfiles, proxies, reglas, scripts y módulos de este dispositivo se sustituirán por los de la copia. Lo que no esté en ella se eliminará';

  @override
  String get noBackupsDesc =>
      'Una copia contiene los perfiles y los ajustes de la aplicación';

  @override
  String get undecryptedMemory =>
      'Faltaba memoria, así que la conexión se transmitió sin descifrar.';

  @override
  String get editDomain => 'Editar dominio';

  @override
  String get connectionNoRequest => 'Sin solicitudes';

  @override
  String get mcpClients => 'Clientes';

  @override
  String get allProfileProxies => 'Todos los proxies de este perfil';

  @override
  String get mcpNoLanAddressHere =>
      'No hay dirección LAN, así que los demás dispositivos no pueden conectarse. Comprueba la conexión de red.';

  @override
  String get backupFailed => 'No se pudo hacer la copia';

  @override
  String get restoreChangedNothing => 'Tus datos actuales no han cambiado';

  @override
  String get mcpTailscaleFailed =>
      'Tailscale ha fallado, así que los demás dispositivos no pueden conectarse a través de él.';

  @override
  String get cannotConnect => 'No se puede conectar';

  @override
  String get tunNotOwnDataDesc =>
      'La carpeta portable no pertenece a esta cuenta de Windows';

  @override
  String get geoFileMissing =>
      'Falta el archivo. Se descarga automáticamente cuando hace falta';

  @override
  String portTaken(Object port) {
    return 'El puerto $port ya está en uso. Elige otro.';
  }

  @override
  String get wiredNetwork => 'Red por cable';

  @override
  String mitmOhosRemoveSteps(Object name) {
    return 'Abre la página de certificados del sistema y elimina allí $name.';
  }

  @override
  String landingNoUdp(Object name) {
    return '$name no admite UDP';
  }

  @override
  String get coreWithoutConfigDesc =>
      'La configuración no sirve; se rechazan todas las conexiones';

  @override
  String get landingGone => 'Ya no está en la suscripción';

  @override
  String get trustedSource => 'Fuente de confianza';

  @override
  String get noProfileToAddTip =>
      'Añada primero un perfil en la página de perfiles';

  @override
  String mcpCallsToday(Object calls) {
    return '$calls';
  }

  @override
  String get landingRuleStuck => 'No se pueden reescribir las reglas';

  @override
  String get dnsProxyServerDomains => 'Dominios de servidores proxy';

  @override
  String get wifiName => 'Nombre de la red Wi-Fi';

  @override
  String get lookupNoRule => 'Ninguna regla coincide';

  @override
  String get undecryptedOther => 'La conexión no se descifró.';

  @override
  String get mcpComputer => 'Sistema del ordenador';

  @override
  String filesNotPutBack(Object details) {
    return 'No se pudieron devolver algunos archivos a su sitio. La flecha indica dónde se conserva el original.\n\n$details';
  }

  @override
  String get onWithoutConfigDesc =>
      'Activado, se aplica con una configuración válida';

  @override
  String captureTurnOffTip(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se borrarán las $count solicitudes HTTP registradas.',
      one: 'Se borrará la solicitud HTTP registrada.',
    );
    return '$_temp0';
  }

  @override
  String get mcpSaveTokenNotePowerShell =>
      'Ejecútalo en PowerShell y pega el token cuando aparezca Token. Repítelo después de regenerar el token.';

  @override
  String get lookupPending => 'Consultando';

  @override
  String get selectProfile => 'Elegir un perfil';

  @override
  String coreMemoryUsed(Object size) {
    return 'Usa $size de memoria';
  }

  @override
  String get mcpByHand => 'Introducir a mano';

  @override
  String get onWhilePausedDesc => 'Activado, en pausa en esta red';

  @override
  String get removeAccount => 'Quitar cuenta';

  @override
  String pausedOn(Object network) {
    return 'En pausa en $network';
  }

  @override
  String get mcpTailscaleNeedsLogin =>
      'Tailscale necesita que inicies sesión, así que los demás dispositivos no pueden conectarse a través de él.';

  @override
  String get lookupStoppedTip => 'Inícialo para poder consultar';

  @override
  String get hide => 'Ocultar';

  @override
  String get backUpNow => 'Hacer copia ahora';

  @override
  String get undecryptedSessions =>
      'Se alcanzó el máximo de conexiones descifradas a la vez, así que esta se transmitió sin descifrar.';

  @override
  String get lookupNoRecent => 'Ninguna solicitud reciente coincide';

  @override
  String get backupsFromLastTime => 'La lista es de la última lectura';

  @override
  String get connectionsUndecrypted => 'Sin descifrar';

  @override
  String get ruleActionUserAgentDesc =>
      'Coincide con el User-Agent de una petición con * y ?; en HTTPS, solo si se descifra';

  @override
  String get proxyGroupsNotInDirect => 'No se usan en Directo';

  @override
  String get mitmCertificateUntrusted => 'Certificado no fiable';

  @override
  String dnsOpeningUnknown(Object opening) {
    return 'La dirección no puede empezar por $opening. Usa tcp://, tls://, https:// o quic://, o solo una dirección IP.';
  }

  @override
  String get mitmIosSettingsBackNote =>
      'Si Ajustes se abre en la página de esta app, vuelve a la primera pantalla.';

  @override
  String get configInvalid => 'Error de configuración';

  @override
  String get mcpSaveToken => '1. Guardar el token';

  @override
  String get backupBusy =>
      'Hay otra copia de seguridad o restauración en curso. Inténtalo de nuevo cuando termine';

  @override
  String get connectionsDecryptionFailed => 'Error de descifrado';

  @override
  String get webDavWrongLogin => 'La cuenta o la contraseña no son correctas';

  @override
  String get updateFailedTap => 'Error al actualizar. Toca para ver';

  @override
  String get landingHasFront => 'El proxy de salida ya tiene uno ascendente';

  @override
  String get editProxyProvider => 'Editar proveedor de proxies';

  @override
  String get landingCannotFollow => 'No puede pasar por otro proxy';

  @override
  String get configNotApplied => 'No se pudo aplicar la configuración';

  @override
  String get tunPendingDesc => 'Esperando la autorización del sistema';

  @override
  String lookupUnknownNeeds(Object needs) {
    return 'Depende de: $needs';
  }

  @override
  String get dnsAddressInvalid =>
      'Aquí las comas, los espacios y los puntos y comas separan los servidores; la dirección no puede contenerlos';

  @override
  String get dnsAddressDesc =>
      'También sirven las direcciones que empiezan por https://, tls:// o quic://.';

  @override
  String lookupUnknown(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reglas pueden coincidir antes',
      one: '1 regla puede coincidir antes',
    );
    return '$_temp0';
  }

  @override
  String get portableTunUnavailable =>
      'No se puede usar TUN porque la carpeta portable no pertenece a tu cuenta de Windows. Mueve FlClash a una unidad local o ejecútalo como administrador.';

  @override
  String get deleteBackupsTip =>
      'Se eliminan del servidor y no se pueden recuperar.';

  @override
  String get currentWifi => 'Wi-Fi actual';

  @override
  String get tunOffDesc =>
      'Al activarlo, el tráfico de todas las apps pasa por FlClash';

  @override
  String get mcpNoLanAddress =>
      'No hay dirección LAN, así que los demás dispositivos no pueden conectarse. Conéctate a una red Wi-Fi.';

  @override
  String get addAccount => 'Añadir cuenta';

  @override
  String get skippedRules => 'Reglas omitidas';

  @override
  String get cellularNetwork => 'Red móvil';

  @override
  String get lookup => 'Consulta';

  @override
  String get undecryptedProtocol =>
      'La app solo pidió protocolos que no se pueden descifrar, así que la conexión se transmitió tal cual.';

  @override
  String get landingNotWithProxy => 'No junto con un proxy';

  @override
  String get landingSite => 'Sitio web';

  @override
  String get systemProxyDown => 'Proxy del sistema inactivo';

  @override
  String get mcpConnect => 'Conectar un cliente';

  @override
  String get actionFailed => 'La acción ha fallado';

  @override
  String get lookupJudgedBy => 'Dirección usada para decidir';

  @override
  String get mcpAllowTailscale => 'Permitir el acceso desde Tailscale';

  @override
  String get networkTlsUnsupportedError =>
      'El cifrado del servidor es demasiado antiguo para una conexión segura';

  @override
  String get captureNotReady => 'No está listo';

  @override
  String get restoreOnlyProfiles => 'Solo los perfiles';

  @override
  String storageFailed(Object error) {
    return 'No se pudieron leer o guardar los datos de la app: $error';
  }

  @override
  String get landingNotLocal => 'No con un proxy local';

  @override
  String get authorizeAgain => 'Autorizar de nuevo';

  @override
  String get usageRecentDesc => 'Uso de los últimos 7 días';

  @override
  String get undecryptedUntrusted =>
      'No había en uso ningún certificado de confianza para este dispositivo, así que la conexión no se descifró.';

  @override
  String get undecryptedUnaccepted =>
      'El certificado o el TLS del servidor no superó la comprobación, así que la conexión se transmitió sin descifrar.';

  @override
  String get dnsProxyServerRequiredTip =>
      'No hay servidor para resolver los dominios de los servidores proxy, así que el perfil no se puede cargar.';

  @override
  String get portableCopying =>
      'Copiando los datos del FlClash instalado a la carpeta portable. Puede tardar unos minutos.';

  @override
  String get skippedRulesDesc =>
      'La configuración actual no tiene esos conjuntos de reglas o subreglas, así que estas reglas que añadiste no tienen efecto y las que rechazan no bloquean nada: el tráfico sigue con las reglas siguientes. Volverán en cuanto la configuración los tenga de nuevo.';

  @override
  String get noWebDavAccount => 'Aún no hay cuenta de WebDAV';

  @override
  String get mcpConfigFileNote =>
      'Guarda antes el token como en el paso 1 de Claude Code o Codex. La forma de escribir una variable depende del cliente; consulta su documentación.';

  @override
  String get ruleActionScriptDesc =>
      'Decide el script de reglas con este nombre';

  @override
  String get dnsServerIpOnly => 'Usa una dirección IP';

  @override
  String get systemProxyNeedsAdmin =>
      'El proxy del sistema no se cambió: este Mac exige una contraseña de administrador. Desactiva esa opción en Ajustes del Sistema > Privacidad y seguridad > Avanzado.';

  @override
  String mcpCallsTodayFailed(Object calls, Object failures) {
    return '$calls, $failures con error';
  }

  @override
  String get cliAddToPath =>
      'Si la terminal no encuentra flc, añade esta línea a la configuración del shell';

  @override
  String get dnsPolicyOrderDesc =>
      'Se comparan de arriba abajo. Entre dominios contiguos gana el más específico.';

  @override
  String get inEffect => 'Activo';

  @override
  String get invalidUnquotedContent =>
      'El contenido con comas debe ir entre comillas dobles';

  @override
  String get stopFailed => 'No se pudo detener';

  @override
  String get advancedSettings => 'Avanzado';

  @override
  String get mcpNoCallsToday => 'Sin llamadas';

  @override
  String get turningOn => 'Activando';

  @override
  String get trustedSourceDesc =>
      'Puede editar perfiles y ver las claves y el contenido capturado';

  @override
  String get resumeHere => 'Seguir ejecutando aquí';

  @override
  String get lookupRejected => 'Rechazado';

  @override
  String get coreOutdatedTip =>
      'La versión del núcleo no coincide con la de la aplicación. Reinicia el núcleo.';

  @override
  String get landingEmpty => 'Aún sin configurar';

  @override
  String get undecryptedUnfinished =>
      'La negociación con la app no se completó. Puede que la app no acepte el certificado, que se desconectara o que no respondiera a tiempo. Si la app no funciona bien, prueba a excluir este host.';

  @override
  String get lookupUnknownRules => 'Reglas que pueden coincidir antes';

  @override
  String get undecryptedSilent =>
      'No llegaron suficientes datos a tiempo, así que la conexión se transmitió sin descifrar.';

  @override
  String get mcpTailscaleNeedsApproval =>
      'Este dispositivo espera la aprobación de un administrador de Tailscale, así que los demás dispositivos no pueden conectarse a través de él.';

  @override
  String get captureTurnOn => 'Activar la captura HTTP';

  @override
  String get ruleActionUrlRegexDesc =>
      'Coincide con la URL de una petición; en HTTPS, solo si se descifra';

  @override
  String get packingBackup => 'Preparando';

  @override
  String get unused => 'Sin usar';

  @override
  String get ageSecretKeyInvalid => 'El formato de la clave no es correcto';

  @override
  String get proxyGroupsAfterProfile => 'Añade primero un perfil';

  @override
  String get lookupRulePosition => 'Posición';

  @override
  String get tunDown => 'TUN no iniciado';

  @override
  String invalidCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count no válidos',
      one: '1 no válido',
    );
    return '$_temp0';
  }

  @override
  String get mcpLongestTime => 'Tiempo máximo';

  @override
  String get mcpAverageTime => 'Tiempo medio';

  @override
  String get landingTest => 'Probar';

  @override
  String get mcpNeedsVpn => 'Solo funciona mientras la VPN está activada.';

  @override
  String usageFirstShown(Object count) {
    return 'Solo se muestran los primeros $count';
  }

  @override
  String mcpFailed(Object count) {
    return 'Con error: $count';
  }

  @override
  String get usageRatio => 'Cuota';

  @override
  String get captureNeedsCertificate => 'Confía en el certificado para HTTPS';

  @override
  String get dnsSpecifiedSeparately => 'Por separado';

  @override
  String get mcpTailscaleOff =>
      'Tailscale está desactivado, así que los demás dispositivos no pueden conectarse a través de él.';

  @override
  String updatedAgo(Object time) {
    return 'Actualizado $time';
  }

  @override
  String get providerSourceMissing => 'El perfil de origen ya no existe';

  @override
  String get coreTitle => 'Núcleo';

  @override
  String get regenerateTokenTip =>
      'El token actual deja de funcionar de inmediato. Cada asistente que lo use necesitará el nuevo.';

  @override
  String get thisMonth => 'Este mes';

  @override
  String deleteBackups(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Eliminar $count copias?',
      one: '¿Eliminar esta copia?',
    );
    return '$_temp0';
  }

  @override
  String get mitmModuleUpdating => 'Actualizando…';

  @override
  String get memoryLowDisconnected =>
      'Se cerraron las conexiones abiertas por falta de memoria. Reintenta lo que se haya interrumpido.';

  @override
  String get onAfterStartDesc => 'Activado, se aplica al iniciar';

  @override
  String get mcpLan => 'LAN';

  @override
  String get webDavNameTaken =>
      'Otro dispositivo hizo una copia en el mismo momento. Inténtalo de nuevo';

  @override
  String mcpAddToNote(Object client) {
    return 'Ejecútalo en una ventana de terminal nueva e inicia $client desde una ventana así a partir de ahora.';
  }

  @override
  String get mitmAllScripts => 'Todos los scripts';

  @override
  String get undecryptedUnsigned =>
      'No se pudo crear un certificado para este host, así que la conexión se cerró.';

  @override
  String landingOwnFront(Object name) {
    return 'Ascendente propio: $name';
  }

  @override
  String get dnsSpecifiedDomains => 'Dominios específicos';

  @override
  String mitmOhosRemovePageFailed(Object name) {
    return 'No se abrió la página de certificados del sistema. Busca «certificado» en Ajustes y elimina allí $name.';
  }

  @override
  String get mcpNotTrusted => 'Fuente sin confianza';

  @override
  String get wifiNameUnknownAlwaysDesc =>
      'Las redes Wi-Fi añadidas se aplicarán cuando el permiso de ubicación sea «Permitir todo el tiempo».';

  @override
  String mitmIosRemoveSteps(Object name) {
    return 'Si instalaste $name, ábrelo en Ajustes › General › VPN y gestión de dispositivos y elimínalo.';
  }

  @override
  String get dnsParallelDesc =>
      'Se consultan todos a la vez y se usa la primera respuesta.';

  @override
  String get mcpFailures => 'Causas de los errores';

  @override
  String get refreshBackups => 'Actualizar';

  @override
  String landingRowLabel(Object via, Object exit) {
    return 'Ascendente $via, proxy de salida $exit';
  }

  @override
  String get landingNotSelf => 'No puede pasar por sí mismo';

  @override
  String get ageUndecryptable =>
      'No se puede descifrar con esta clave. Compruebe la clave o el archivo';

  @override
  String get landingGlobalMode => 'Sin efecto en modo global';

  @override
  String get mcpNoteTunnel =>
      'Aunque esté desactivado, un asistente puede ver los registros de acceso, detener FlClash y cambiar de nodo, de perfil y de modo.';

  @override
  String get lookupIdle => 'Consulta un dominio o una IP';

  @override
  String get mcpAllowLan => 'Permitir el acceso desde la LAN';

  @override
  String get editDnsServer => 'Editar servidor';

  @override
  String get mcpSaveTokenNote =>
      'Ejecútalo en una terminal y pega el token cuando aparezca Token. Solo tú podrás leer el archivo donde se guarda. Repítelo después de regenerar el token.';

  @override
  String get editAccount => 'Editar cuenta';

  @override
  String get meshNoExitNodeNote =>
      'TAILSCALE solo se puede elegir en las reglas y los grupos cuando hay un nodo de salida seleccionado.';

  @override
  String currentProfileOnly(Object name) {
    return 'Solo se aplica al perfil actual «$name»';
  }

  @override
  String get lookupNeedProcess => 'la aplicación';

  @override
  String get mcpCalls => 'Accesos';

  @override
  String get mitmRunStaleTip =>
      'Es posible que la VPN siga usando el certificado anterior. Reinicia la VPN.';

  @override
  String get mcpLanNote =>
      'La conexión no está cifrada: actívalo solo en redes de confianza.';

  @override
  String get mcpWrongToken => 'Token incorrecto';

  @override
  String get dnsDirectDomains => 'Dominios directos';

  @override
  String get mitmIosInstallSteps =>
      'Se abre una página de Safari que pregunta si descargar un perfil. Permítelo y cierra la página.';

  @override
  String get tunnelPermissionNotGranted =>
      'No se concedió el permiso de VPN, así que la VPN no se inició.';

  @override
  String get systemProxyOffDesc =>
      'Al activarlo, las apps que siguen el proxy del sistema pasan por FlClash';

  @override
  String get dnsSpecify => 'Definir';

  @override
  String mitmIosRemainingSteps(Object name) {
    return '1. En la primera pantalla de Ajustes, toca Perfil descargado e instala $name antes de 8 minutos.\n2. En Ajustes › General › Información › Ajustes de confianza de certificados, activa la plena confianza para $name.\n\nSi la protección en caso de robo del dispositivo está activada, instálalo en un lugar conocido.';
  }

  @override
  String resetSettingsFailed(Object detail) {
    return 'No se pudieron restablecer los ajustes: $detail';
  }

  @override
  String get wifiNameUnknown => 'No se puede leer el nombre de la red Wi-Fi';

  @override
  String get addDomain => 'Añadir dominio';

  @override
  String get install => 'Instalar';

  @override
  String get resumesOnLeave => 'Se reanuda al salir';

  @override
  String get globalRules => 'Reglas globales';

  @override
  String get systemProxyOnDesc =>
      'Las apps que siguen el proxy del sistema pasan por FlClash';

  @override
  String get lookupHint => 'Dominio, IP o URL';

  @override
  String get portableInUse =>
      'Hay otro FlClash en ejecución. Ciérralo y vuelve a iniciar este.';

  @override
  String cliInstallTip(Object path) {
    return 'Se instalará en $path. Después podrás usar flc en una terminal.';
  }

  @override
  String get lookupNoRecentTip => 'Puedes consultarlo igualmente';

  @override
  String get lookupNeedHttp => 'el contenido de la solicitud';

  @override
  String get lookupNeedSource => 'el dispositivo de origen';

  @override
  String cliRemoveTip(Object path) {
    return 'Instalado en $path. ¿Quieres quitarlo?';
  }

  @override
  String get providerAwaitsStart => 'Se actualiza al iniciar';

  @override
  String landingNoneFor(Object name) {
    return '$name, sin proxy de salida';
  }

  @override
  String get notSpecified => 'Sin definir';

  @override
  String get systemProxyAdminDesc =>
      'Este Mac pide una contraseña de administrador para cambiar la red';

  @override
  String get uploadingBackup => 'Subiendo';

  @override
  String get restoreAll => 'Todos los datos';

  @override
  String mitmOhosPageFailed(Object fileName) {
    return 'No se abrió la página de certificados del sistema. Busca «certificado» en Ajustes e instala $fileName desde ahí.';
  }

  @override
  String get dnsProxyServerLoopTip =>
      'No hay servidor para resolver los dominios de los servidores proxy. También pasan por un proxy, y los nodos pueden no conectar.';

  @override
  String get mcpNote =>
      'Aunque esté desactivado, un asistente puede ver los registros de acceso, iniciar y detener FlClash y cambiar de nodo, de perfil y de modo.';

  @override
  String get captureTurnOff => 'Desactivar la captura HTTP';

  @override
  String backupsLeft(num count, Object reason) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se eliminaron $count copias',
      one: 'No se eliminó 1 copia',
    );
    return '$_temp0: $reason';
  }

  @override
  String selectedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seleccionados',
      one: '$count seleccionado',
    );
    return '$_temp0';
  }

  @override
  String get spacedList => 'Espaciada';

  @override
  String get resumedUntilLeave => 'Bajo demanda de nuevo al salir';

  @override
  String get mcpConfigFile => 'Escribir en un archivo de configuración';

  @override
  String get tunRefusedDesc =>
      'Autorización rechazada: TUN no se usa en esta ejecución';

  @override
  String get addWifi => 'Añadir Wi-Fi';

  @override
  String get settingsDamaged =>
      'Los ajustes están dañados. Al restablecerlos se eliminan todos; se conservan los perfiles, las reglas y los scripts. Si no se restablecen, la aplicación se cierra.';

  @override
  String forceRestartDrops(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se cortarán $count conexiones',
      one: 'Se cortará 1 conexión',
    );
    return '$_temp0';
  }

  @override
  String get landingNotWithGroup => 'No junto con un grupo';

  @override
  String get unaddedProfiles => 'Perfiles no añadidos';

  @override
  String unloadedRuleSetsDesc(Object names) {
    return 'Las reglas que usan $names no tienen efecto.';
  }

  @override
  String get cannotImport => 'No se puede importar';

  @override
  String get resumedOnce => 'Sigue en ejecución esta vez';

  @override
  String get backupUnreadable =>
      'Parte de esta copia no se puede leer, así que no se puede restaurar';

  @override
  String get dividedList => 'Separadores';

  @override
  String get stopped => 'Detenido';

  @override
  String get notInstalled => 'No instalado';

  @override
  String get lookupRuleFailed => 'Error al consultar las reglas';

  @override
  String get mitmNoRequestTip =>
      'La conexión se descifró, pero terminó antes de que la app enviara una solicitud. Puede que la app la abriera por adelantado o que no acepte el descifrado. Si la app no funciona bien, prueba a excluir este host.';

  @override
  String get noAccount => 'Sin cuenta añadida';

  @override
  String get backupDone => 'Copia completada';

  @override
  String get mcpKeepsOn =>
      'Sigue funcionando con la ventana cerrada y se detiene al salir de FlClash.';

  @override
  String get usedDnsServers => 'Servidores en uso';

  @override
  String cliPackaged(Object path) {
    return 'Instalado en $path junto con FlClash.';
  }

  @override
  String get noSharedDirectory =>
      'La app se firmó sin un App Group utilizable, por lo que no puede iniciarse. Vuelve a firmar la app y sus extensiones con perfiles de aprovisionamiento que incluyan App Groups y Network Extensions.';

  @override
  String get starting => 'Iniciando';

  @override
  String get captureNeedsHost => 'Añade un host para registrar';

  @override
  String get wifiNameUnknownDesc =>
      'Las redes Wi-Fi añadidas se aplicarán cuando concedas el permiso de ubicación.';

  @override
  String get systemDns => 'DNS del sistema';

  @override
  String get restoreFromFile => 'Restaurar desde un archivo';

  @override
  String get restoreOnlyProfilesDesc =>
      'Los ajustes de la aplicación no cambian';

  @override
  String get mcpLanRefused =>
      'Para permitir el acceso desde la LAN se necesita el permiso Dispositivos cercanos. Actívalo en los ajustes de la aplicación.';

  @override
  String get undecryptedUnlisted =>
      'El nombre de servidor que envió la app no está en la lista de hosts, así que la conexión no se descifró.';

  @override
  String get vpnStopTimedOut => 'La VPN no se detuvo a tiempo y sigue activa.';

  @override
  String get mcpClient => 'Cliente';

  @override
  String get hostStopped =>
      'El proceso en segundo plano de FlClash se detuvo. Reinicia FlClash para continuar';

  @override
  String get refreshingBackups => 'Actualizando';

  @override
  String get captureNoHost => 'Sin hosts';

  @override
  String get currentNetwork => 'Red actual';

  @override
  String get tunHelperMissingDesc =>
      'El servicio Helper no está disponible. Reinstala FlClash.';

  @override
  String get unloadedRuleSets => 'Proveedores de reglas no cargados';

  @override
  String get tunOnDesc =>
      'El tráfico de todas las apps de este equipo pasa por FlClash';

  @override
  String get shownAfterStart => 'Aparecerán al iniciar';

  @override
  String get mitmIosDownloadFailed =>
      'La página de Safari no descargó el certificado. Inténtalo de nuevo o expórtalo y abre el archivo en Archivos.';

  @override
  String get dnsParamsInvalid =>
      'Escribe cada parámetro como nombre=valor y únelos con &';

  @override
  String get otherSettings => 'Otros ajustes';

  @override
  String lacksRuleSet(Object name) {
    return 'No hay conjunto de reglas $name';
  }

  @override
  String get noBackups => 'Aún no hay copias';

  @override
  String get addProxyProvider => 'Añadir proveedor de proxies';

  @override
  String cliNameTaken(Object path) {
    return '$path pertenece a otro programa, así que no se puede instalar flc.';
  }

  @override
  String get otherWifi => 'Otras redes Wi-Fi';

  @override
  String mcpSucceeded(Object percent) {
    return '$percent% correctas';
  }

  @override
  String get landingDeleted => 'Eliminado';

  @override
  String tunnelRoutesExceeded(int limit, int count) {
    return 'El sistema admite como máximo $limit rutas VPN, pero los ajustes requieren $count';
  }

  @override
  String get dnsNoServersKept =>
      'Si no se añade ninguno, no se sustituye nada.';

  @override
  String get portableNotCopied =>
      'No se pudieron copiar los datos anteriores de FlClash a la carpeta portable. Se volverá a intentar en el próximo inicio.';

  @override
  String get lookupIdleTip =>
      'Mira qué regla coincide, por qué proxy pasa y qué direcciones se obtienen';

  @override
  String settingsNotCleared(Object error) {
    return 'El borrado de los datos se interrumpió: $error\n\nCierra otros programas que puedan estar usando estos ajustes y vuelve a iniciar FlClash. Si no se soluciona, reinicia el ordenador.';
  }

  @override
  String get localImportPermissionDenied =>
      'Para acceder a la red local se necesita el permiso Dispositivos cercanos. Actívalo en los ajustes de la aplicación.';

  @override
  String get lookupNeedScript => 'el resultado del script';

  @override
  String get removeAccountTip => 'Las copias del servidor se conservan.';

  @override
  String get portableNotWritable =>
      'FlClash no puede escribir en la carpeta portable que está junto al programa. Mueve FlClash a una carpeta en la que puedas escribir y vuelve a iniciarlo.';

  @override
  String mitmModuleRequirementUnknownTip(Object requirement) {
    return 'El módulo requiere $requirement. No se puede determinar si este dispositivo lo cumple, así que el módulo no está activo.';
  }

  @override
  String mcpAddToNotePowerShell(Object client) {
    return 'Ejecútalo en una ventana de PowerShell nueva e inicia $client desde una ventana así a partir de ahora.';
  }

  @override
  String get landingIgnoresFront => 'No se usa su propio ascendente';

  @override
  String get settingsDamagedWithProfiles =>
      'Los ajustes están dañados. Al restablecerlos se eliminan todos, junto con los perfiles. Si no se restablecen, la aplicación se cierra.';

  @override
  String get captureTurnOnTip =>
      'También se activará el descifrado HTTPS. FlClash podrá leer todo lo que se envíe a los hosts descifrados, incluidas cookies y contraseñas.';

  @override
  String get backupToFile => 'Guardar una copia en un archivo';

  @override
  String get allWifi => 'Todas las redes Wi-Fi';

  @override
  String addModuleFromUrlTip(Object url) {
    return '¿Quieres añadir un módulo a partir de $url?';
  }

  @override
  String get providerNotDownloaded => 'Sin descargar';

  @override
  String get selectBackups => 'Seleccionar';

  @override
  String get dnsFollowRulesDesc =>
      'Con «Respetar reglas», los servidores sin salida siguen las reglas.';

  @override
  String get landingWholePath => 'Ruta completa';

  @override
  String get dnsServerDomains => 'Dominios de servidores DNS';

  @override
  String get dashboardSwitchDesc => 'Interruptor';

  @override
  String get addDnsServer => 'Añadir servidor';

  @override
  String get backupFileUnreadable => 'No se puede leer este archivo';

  @override
  String tunnelAddressRefused(Object address) {
    return 'La dirección VPN «$address» de los ajustes no se puede usar. Introduce una dirección y un prefijo válidos.';
  }

  @override
  String updateAvailable(Object version) {
    return 'La versión $version está disponible. Toca para abrir la aplicación.';
  }

  @override
  String get updateDownloading => 'Descargando actualización';

  @override
  String get hyperOs => 'HyperOS';

  @override
  String get liveUpdates => 'Actualizaciones en vivo';

  @override
  String get appleLiquidGlass => 'Apple Liquid Glass';

  @override
  String get newVersionAvailable => 'Nueva versión';

  @override
  String get themeSkin => 'Piel';
}
