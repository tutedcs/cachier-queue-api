namespace CashierQueueAPI.Models
{
    public class CajaEstadoLog
    {
        public int idLog { get; set; }
        public int idCaja { get; set; }
        public int? idUsuario { get; set; }
        public bool estadoAnterior { get; set; }
        public bool estadoNuevo { get; set; }
        public string tipoEvento { get; set; }
        public DateTime fechaLog { get; set; }
        public string? observaciones { get; set; }
    }
}