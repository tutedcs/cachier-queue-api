namespace CashierQueueAPI.Models
{
    public class Cajas
    {
        public int idCaja { get; set; }
        public int nCaja { get; set; }
        public int seccion { get; set; }
        public bool isLogged { get; set; }
        public bool Disponible { get; set; } = true; // NUEVO CAMPO para estado persistente

    }
}
