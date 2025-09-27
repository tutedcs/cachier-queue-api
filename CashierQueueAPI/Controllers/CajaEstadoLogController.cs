using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Dapper;
using System.Data.SqlClient;
using System.Data;
using CashierQueueAPI.Models;
using System.Text;

namespace CashierQueueAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class CajaEstadoLogController : ControllerBase
    {
        private readonly string cadenaSQL;

        public CajaEstadoLogController(IConfiguration config)
        {
            cadenaSQL = config.GetConnectionString("CadenaSQL") ?? throw new ArgumentNullException(nameof(cadenaSQL), "Connection string cannot be null.");
        }

        [HttpGet]
        [Route("GetLogs")]
        public IActionResult GetLogsEstadoCajas()
        {
            List<CajaEstadoLogDto> lista = new List<CajaEstadoLogDto>();

            try
            {
                using (var conexion = new SqlConnection(cadenaSQL))
                {
                    conexion.Open();
                    var query = @"
                        SELECT 
                            cel.idLog,
                            c.nCaja,
                            s.nombre AS nombreSeccion,
                            ISNULL(u.nombre, 'Sistema') AS nombreUsuario,
                            ISNULL(u.apellido, '') AS apellidoUsuario,
                            CASE 
                                WHEN cel.estadoAnterior = 1 THEN 'Disponible'
                                ELSE 'Ocupado'
                            END AS estadoAnterior,
                            CASE 
                                WHEN cel.estadoNuevo = 1 THEN 'Disponible'
                                ELSE 'Ocupado'
                            END AS estadoNuevo,
                            cel.tipoEvento,
                            cel.fechaLog,
                            cel.observaciones
                        FROM CAJA_ESTADO_LOG cel
                        INNER JOIN CAJAS c ON cel.idCaja = c.idCaja
                        INNER JOIN SECCION s ON c.seccion = s.idSeccion
                        LEFT JOIN USUARIO u ON cel.idUsuario = u.idUsuario
                        ORDER BY cel.fechaLog DESC";

                    lista = conexion.Query<CajaEstadoLogDto>(query).ToList();
                }

                if (lista == null || !lista.Any())
                {
                    return StatusCode(StatusCodes.Status404NotFound, new { mensaje = "No se encontraron logs de estado de cajas." });
                }

                return StatusCode(StatusCodes.Status200OK, new { code = "200", Response = lista });
            }
            catch (SqlException sqlEx)
            {
                return StatusCode(StatusCodes.Status500InternalServerError, new { mensaje = "Error al conectar con la base de datos.", detalle = sqlEx.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(StatusCodes.Status500InternalServerError, new { mensaje = "Error interno del servidor.", detalle = ex.Message });
            }
        }

        [HttpGet]
        [Route("GetLogsByCaja/{idCaja}")]
        public IActionResult GetLogsEstadoPorCaja(int idCaja)
        {
            List<CajaEstadoLogDto> lista = new List<CajaEstadoLogDto>();

            try
            {
                using (var conexion = new SqlConnection(cadenaSQL))
                {
                    conexion.Open();
                    var query = @"
                        SELECT 
                            cel.idLog,
                            c.nCaja,
                            s.nombre as nombreSeccion,
                            ISNULL(u.nombre, 'Sistema') as nombreUsuario,
                            ISNULL(u.apellido, '') as apellidoUsuario,
                            CASE 
                                WHEN cel.estadoAnterior = 1 THEN 'Disponible'
                                ELSE 'Ocupado'
                            END as estadoAnterior,
                            CASE 
                                WHEN cel.estadoNuevo = 1 THEN 'Disponible'
                                ELSE 'Ocupado'
                            END as estadoNuevo,
                            cel.tipoEvento,
                            cel.fechaLog,
                            cel.observaciones
                        FROM CAJA_ESTADO_LOG cel
                        INNER JOIN CAJAS c ON cel.idCaja = c.idCaja
                        INNER JOIN SECCION s ON c.seccion = s.idSeccion
                        LEFT JOIN USUARIO u ON cel.idUsuario = u.idUsuario
                        WHERE cel.idCaja = @IdCaja
                        ORDER BY cel.fechaLog DESC";

                    lista = conexion.Query<CajaEstadoLogDto>(query, new { IdCaja = idCaja }).ToList();
                }

                if (lista == null || !lista.Any())
                {
                    return StatusCode(StatusCodes.Status404NotFound, new { mensaje = $"No se encontraron logs para la caja {idCaja}." });
                }

                return StatusCode(StatusCodes.Status200OK, new { code = "200", Response = lista });
            }
            catch (SqlException sqlEx)
            {
                return StatusCode(StatusCodes.Status500InternalServerError, new { mensaje = "Error al conectar con la base de datos.", detalle = sqlEx.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(StatusCodes.Status500InternalServerError, new { mensaje = "Error interno del servidor.", detalle = ex.Message });
            }
        }

        [HttpGet]
        [Route("GetLogsByUsuario/{idUsuario}")]
        public IActionResult GetLogsEstadoPorUsuario(int idUsuario)
        {
            List<CajaEstadoLogDto> lista = new List<CajaEstadoLogDto>();

            try
            {
                using (var conexion = new SqlConnection(cadenaSQL))
                {
                    conexion.Open();
                    var query = @"
                        SELECT 
                            cel.idLog,
                            c.nCaja,
                            s.nombre as nombreSeccion,
                            ISNULL(u.nombre, 'Sistema') as nombreUsuario,
                            ISNULL(u.apellido, '') as apellidoUsuario,
                            CASE 
                                WHEN cel.estadoAnterior = 1 THEN 'Disponible'
                                ELSE 'Ocupado'
                            END as estadoAnterior,
                            CASE 
                                WHEN cel.estadoNuevo = 1 THEN 'Disponible'
                                ELSE 'Ocupado'
                            END as estadoNuevo,
                            cel.tipoEvento,
                            cel.fechaLog,
                            cel.observaciones
                        FROM CAJA_ESTADO_LOG cel
                        INNER JOIN CAJAS c ON cel.idCaja = c.idCaja
                        INNER JOIN SECCION s ON c.seccion = s.idSeccion
                        LEFT JOIN USUARIO u ON cel.idUsuario = u.idUsuario
                        WHERE cel.idUsuario = @IdUsuario
                        ORDER BY cel.fechaLog DESC";

                    lista = conexion.Query<CajaEstadoLogDto>(query, new { IdUsuario = idUsuario }).ToList();
                }

                if (lista == null || !lista.Any())
                {
                    return StatusCode(StatusCodes.Status404NotFound, new { mensaje = $"No se encontraron logs para el usuario {idUsuario}." });
                }

                return StatusCode(StatusCodes.Status200OK, new { code = "200", Response = lista });
            }
            catch (SqlException sqlEx)
            {
                return StatusCode(StatusCodes.Status500InternalServerError, new { mensaje = "Error al conectar con la base de datos.", detalle = sqlEx.Message });
            }
            catch (Exception ex)
            {
                return StatusCode(StatusCodes.Status500InternalServerError, new { mensaje = "Error interno del servidor.", detalle = ex.Message });
            }
        }

        [HttpGet]
        [Route("ExportLogs")]
        public IActionResult GetTodosCsv()
        {
            try
            {
                using (var conexion = new SqlConnection(cadenaSQL))
                {
                    conexion.Open();

                    string query = @"
                SELECT 
                    cel.idLog,
                    c.nCaja,
                    s.nombre as nombreSeccion,
                    u.nombre as nombreUsuario,
                    u.apellido as apellidoUsuario,
                    CASE 
                        WHEN cel.estadoAnterior = 1 THEN 'Disponible'
                        ELSE 'Ocupado'
                    END as estadoAnterior,
                    CASE 
                        WHEN cel.estadoNuevo = 1 THEN 'Disponible'
                        ELSE 'Ocupado'
                    END as estadoNuevo,
                    cel.tipoEvento,
                    cel.fechaLog,
                    cel.observaciones
                FROM CAJA_ESTADO_LOG cel
                INNER JOIN CAJAS c ON cel.idCaja = c.idCaja
                INNER JOIN SECCION s ON c.seccion = s.idSeccion
                LEFT JOIN USUARIO u ON cel.idUsuario = u.idUsuario
                ORDER BY cel.fechaLog DESC";

                    var logs = conexion.Query(query).ToList(); // Resultado dinámico

                    var csv = new StringBuilder();

                    // Encabezado CSV
                    csv.AppendLine("idLog,Fecha del cambio,Sección,N° de caja,Usuario,Estado anterior,Estado nuevo,Tipo de evento,Observaciones");

                    // Filas
                    foreach (var log in logs)
                    {
                        string idLog = log.idLog.ToString();
                        string fechaCambio = ((DateTime)log.fechaLog).ToString("yyyy-MM-dd HH:mm:ss");
                        string seccion = log.nombreSeccion ?? "";
                        string nCaja = log.nCaja?.ToString() ?? "";
                        string nombreUsuario = !string.IsNullOrEmpty(log.nombreUsuario) && !string.IsNullOrEmpty(log.apellidoUsuario) 
                            ? $"{log.nombreUsuario} {log.apellidoUsuario}" 
                            : "Sistema";
                        string estadoAnterior = log.estadoAnterior ?? "";
                        string estadoNuevo = log.estadoNuevo ?? "";
                        string tipoEvento = log.tipoEvento ?? "";
                        string observaciones = log.observaciones ?? "";

                        // Escapar comillas en las observaciones para CSV
                        observaciones = observaciones.Replace("\"", "\"\"");
                        if (observaciones.Contains(",") || observaciones.Contains("\"") || observaciones.Contains("\n"))
                        {
                            observaciones = $"\"{observaciones}\"";
                        }

                        csv.AppendLine($"{idLog},{fechaCambio},{seccion},{nCaja},{nombreUsuario},{estadoAnterior},{estadoNuevo},{tipoEvento},{observaciones}");
                    }

                    // Convertir a bytes y retornar archivo
                    byte[] bytes = Encoding.UTF8.GetBytes(csv.ToString());
                    return File(bytes, "text/csv", "Logs_Estado_Cajas.csv");
                }
            }
            catch (Exception ex)
            {
                return StatusCode(StatusCodes.Status500InternalServerError, new { mensaje = "Error interno del servidor: " + ex.Message });
            }
        }
    }
}