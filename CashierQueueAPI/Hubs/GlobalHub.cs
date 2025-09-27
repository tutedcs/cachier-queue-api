using Microsoft.AspNetCore.SignalR;
using System.Data.SqlClient;
using Dapper;

namespace CashierQueueAPI.Hubs
{
    public class GlobalHub : Hub
    {
        private readonly string _cadenaSQL;

        public GlobalHub(IConfiguration config)
        {
            _cadenaSQL = config.GetConnectionString("CadenaSQL") ?? throw new ArgumentNullException("Connection string cannot be null.");
        }

        public async Task JoinSection(string seccionName)
        {
            await Groups.AddToGroupAsync(Context.ConnectionId, seccionName);
            
            // OPCIONAL: Enviar estado inicial de cajas al conectarse
            var seccionNumber = GetSeccionNumber(seccionName);
            if (seccionNumber > 0)
            {
                var cajasDisponibles = await GetCajasDisponiblesParaSeccion(seccionNumber);
                await Clients.Caller.SendAsync("EstadoInicialCajas", cajasDisponibles);
            }
        }

        // NUEVO MÉTODO para notificar cambios de estado
        public async Task NotificarCambioEstado(int nCaja, int seccion, bool disponible)
        {
            var seccionName = GetSeccionName(seccion);
            
            await Clients.Group(seccionName).SendAsync("EstadoCajaChanged", new {
                nCaja = nCaja,
                seccion = seccion,
                disponible = disponible,
                timestamp = DateTime.Now
            });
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

        // Método auxiliar para mapear nombres de sección a números
        private int GetSeccionNumber(string seccionName)
        {
            return seccionName switch
            {
                "poker-room" => 2,
                "nucleo-1" => 3,
                "nucleo-2" => 4,
                "nucleo-3" => 5,
                _ => 0
            };
        }

        // Método auxiliar para obtener cajas disponibles de una sección
        private async Task<List<object>> GetCajasDisponiblesParaSeccion(int seccionNumber)
        {
            try
            {
                using (var conexion = new SqlConnection(_cadenaSQL))
                {
                    conexion.Open();
                    var query = @"SELECT idCaja, nCaja, seccion, Disponible 
                                 FROM CAJAS 
                                 WHERE seccion = @seccionNumber AND Disponible = 1 AND nCaja > 0";
                    
                    var cajas = await conexion.QueryAsync(query, new { seccionNumber });
                    
                    return cajas.Select(c => new {
                        idCaja = c.idCaja,
                        nCaja = c.nCaja,
                        seccion = c.seccion,
                        disponible = c.Disponible
                    }).Cast<object>().ToList();
                }
            }
            catch (Exception)
            {
                return new List<object>();
            }
        }
    }
}
