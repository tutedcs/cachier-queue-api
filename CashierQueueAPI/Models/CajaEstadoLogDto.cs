namespace CashierQueueAPI.Models
{
    public class CajaEstadoLogDto
    {
        public int idLog { get; set; }
        public int nCaja { get; set; }
        public string nombreSeccion { get; set; } = string.Empty;
        public string? nombreUsuario { get; set; }
        public string? apellidoUsuario { get; set; }
        public string estadoAnterior { get; set; } = string.Empty;
        public string estadoNuevo { get; set; } = string.Empty;
        public string tipoEvento { get; set; } = string.Empty;
        public DateTime fechaLog { get; set; }
        public string? observaciones { get; set; }
    }
}