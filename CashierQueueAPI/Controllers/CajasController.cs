using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Dapper;
using System.Data.SqlClient;
using System.Data;
using CashierQueueAPI.Models;
using Microsoft.AspNetCore.SignalR;
using CashierQueueAPI.Hubs;

namespace CashierQueueAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class CajasController : ControllerBase
    {
        private readonly string cadenaSQL;
        private readonly IHubContext<GlobalHub> _hubContext;

        public CajasController(IConfiguration config, IHubContext<GlobalHub> hubContext)
        {
            cadenaSQL = config.GetConnectionString("CadenaSQL") ?? throw new ArgumentNullException(nameof(cadenaSQL), "Connection string cannot be null.");
            _hubContext = hubContext ?? throw new ArgumentNullException(nameof(hubContext));
        }

        [HttpGet]
        [Route("GetCajas")]
        public IActionResult Lista()
        {
            List<Cajas> lista = new List<Cajas>();

            try
            {
                using (var conexion = new SqlConnection(cadenaSQL))
                {
                    conexion.Open();
                    var query = "SELECT * FROM CAJAS WHERE idCaja > 0";
                    lista = conexion.Query<Cajas>(query).ToList();
                }

                if (lista == null || !lista.Any())
                {
                    return StatusCode(StatusCodes.Status404NotFound, new { mensaje = "No se encontraron cajas." });
                }

                return StatusCode(StatusCodes.Status200OK, new { code = "200", Response = lista });
            }
            catch (SqlException sqlEx)
            {
                return StatusCode(StatusCodes.Status500InternalServerError, new { mensaje = "Error al conectar con la base de datos.", detalle = sqlEx.Message });
            }
            catch (Exception error)
            {
                return StatusCode(StatusCodes.Status500InternalServerError, new { mensaje = error.Message, Response = lista });
            }
        }

        [HttpGet]
        [Route("GetCajasNoLogeadas")]
        public IActionResult ListaNoLogeadas()
        {
            List<Cajas> lista = new List<Cajas>();

            try
            {
                using (var conexion = new SqlConnection(cadenaSQL))
                {
                    conexion.Open();
                    var query = "SELECT * FROM CAJAS WHERE isLogged = 0 AND nCaja > 0";
                    lista = conexion.Query<Cajas>(query).ToList();
                }
                return StatusCode(StatusCodes.Status200OK, new { code = "200", Response = lista });
            }
            catch (Exception error)
            {
                return StatusCode(StatusCodes.Status500InternalServerError, new { mensaje = error.Message, Response = lista });
            }
        }

        [HttpGet]
        [Route("GetCajasXSeccion/{idSeccion}")]
        public IActionResult ListarXSeccion(int idSeccion)
        {
            List<Cajas> lista = new List<Cajas>();

            try
            {
                using (var conexion = new SqlConnection(cadenaSQL))
                {
                    conexion.Open();
                    var query = "SELECT * FROM CAJAS WHERE seccion = @idSeccion";
                    lista = conexion.Query<Cajas>(query, new { idSeccion }).ToList();
                }
                return StatusCode(StatusCodes.Status200OK, new { code = "200", Response = lista });
            }
            catch (Exception error)
            {
                return StatusCode(StatusCodes.Status500InternalServerError, new { mensaje = error.Message, Response = lista });
            }
        }


        [HttpGet]
        [Route("GetInfoCaja/{idCaja}")]
        public IActionResult GetInfoCaja(int idCaja)
        {
            try
            {
                using (var conexion = new SqlConnection(cadenaSQL))
                {
                    conexion.Open();
                    var query = @"SELECT
	                    caja.idCaja,
                        caja.nCaja AS nCaja,
	                    seccion.idSeccion,
                        seccion.nSeccion AS seccion
                    FROM CAJAS AS caja
                    LEFT JOIN SECCION AS seccion ON seccion.idSeccion = caja.seccion
                    WHERE idCaja = @idCaja";
                    var lista = conexion.Query<Cajas>(query, new { idCaja }).ToList();
                    return StatusCode(StatusCodes.Status200OK, new { code = "200", Response = lista });

                }
            }
            catch (Exception error)
            {
                return StatusCode(StatusCodes.Status500InternalServerError, new { mensaje = error.Message });
            }
        }

        [HttpPut]
        [Route("SwitchDisponibilidad/{idCaja}")]
        public async Task<IActionResult> SwitchDisponibilidad(int idCaja, [FromQuery] int? idUsuario = null)
        {
            try
            {
                using (var conexion = new SqlConnection(cadenaSQL))
                {
                    conexion.Open();
                    
                    // Obtener información actual de la caja
                    var cajaQuery = "SELECT idCaja, nCaja, seccion, Disponible FROM CAJAS WHERE idCaja = @idCaja";
                    var caja = conexion.QueryFirstOrDefault<Cajas>(cajaQuery, new { idCaja });
                    
                    if (caja == null)
                        return NotFound(new { mensaje = "Caja no encontrada" });

                    // Guardar el estado anterior para el log
                    var estadoAnterior = caja.Disponible;
                    var nuevoEstado = !caja.Disponible;

                    // Cambiar el estado de disponibilidad
                    var updateQuery = "UPDATE CAJAS SET Disponible = @nuevoEstado WHERE idCaja = @idCaja";
                    await conexion.ExecuteAsync(updateQuery, new { nuevoEstado, idCaja });

                    // Validar si el usuario existe (si se proporciona)
                    int? usuarioValidado = null;
                    if (idUsuario.HasValue)
                    {
                        var usuarioExiste = await conexion.QueryFirstOrDefaultAsync<int?>(
                            "SELECT idUsuario FROM USUARIO WHERE idUsuario = @idUsuario", 
                            new { idUsuario = idUsuario.Value });
                        
                        usuarioValidado = usuarioExiste;
                    }

                    // Registrar el cambio en la tabla de logs
                    var logQuery = @"INSERT INTO CAJA_ESTADO_LOG 
                                    (idCaja, idUsuario, estadoAnterior, estadoNuevo, tipoEvento, observaciones, fechaLog)
                                    VALUES 
                                    (@idCaja, @idUsuario, @estadoAnterior, @estadoNuevo, @tipoEvento, @observaciones, @fechaLog)";
                    await conexion.ExecuteAsync(logQuery, new { 
                        idCaja = caja.idCaja,
                        idUsuario = usuarioValidado,
                        estadoAnterior = estadoAnterior,
                        estadoNuevo = nuevoEstado,
                        tipoEvento = "MANUAL",
                        observaciones = usuarioValidado.HasValue 
                            ? $"Cambio manual por usuario {usuarioValidado} - Caja {caja.nCaja}"
                            : $"Cambio manual sin usuario identificado - Caja {caja.nCaja}",
                        fechaLog = DateTime.UtcNow.AddHours(-3)
                    });

                    // Notificar cambio vía SignalR
                    var seccionName = GetSeccionName(caja.seccion);
                    await _hubContext.Clients.Group(seccionName)
                        .SendAsync("EstadoCajaChanged", new { 
                            idCaja = caja.idCaja,
                            nCaja = caja.nCaja,
                            seccion = caja.seccion,
                            disponible = nuevoEstado,
                            timestamp = DateTime.Now
                        });

                    return Ok(new { 
                        success = true, 
                        disponible = nuevoEstado,
                        mensaje = $"Caja {caja.nCaja} marcada como {(nuevoEstado ? "disponible" : "ocupada")}",
                        logRegistrado = true,
                        usuarioValidado = usuarioValidado.HasValue,
                        idUsuarioRegistrado = usuarioValidado
                    });
                }
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { mensaje = ex.Message });
            }
        }

        [HttpGet]
        [Route("GetDisponiblesXSeccion/{idSeccion}")]
        public async Task<IActionResult> GetDisponiblesXSeccion(int idSeccion)
        {
            try
            {
                using (var conexion = new SqlConnection(cadenaSQL))
                {
                    conexion.Open();
                    var query = @"SELECT idCaja, nCaja, seccion, Disponible 
                                 FROM CAJAS 
                                 WHERE seccion = @idSeccion AND Disponible = 1 AND nCaja > 0";
                    
                    var cajasDisponibles = await conexion.QueryAsync(query, new { idSeccion });
                    
                    var resultado = cajasDisponibles.Select(c => new {
                        idCaja = c.idCaja,
                        nCaja = c.nCaja,
                        seccion = c.seccion,
                        disponible = c.Disponible
                    }).ToList();

                    return Ok(resultado);
                }
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { mensaje = ex.Message });
            }
        }

        // Método auxiliar para mapear números de sección a nombres
        private string GetSeccionName(int seccion)
        {
            return seccion switch
            {
                2 => "poker-room",    // Sección 1 o Poker Room (idSeccion = 2)
                3 => "nucleo-1",      // Sección 2 o Nucleo 1 (idSeccion = 3)
                4 => "nucleo-2",      // Sección 3 o Nucleo 2 (idSeccion = 4)
                5 => "nucleo-3",      // Sección 4 o Nucleo 3 (idSeccion = 5)
                _ => $"seccion-{seccion}"
            };
        }
    }
}
