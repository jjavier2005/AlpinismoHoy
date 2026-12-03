package alpinismo

type Boletin struct {
	cumbresPorNombre         map[string]CumbreMontana
	altitudEstacionPorCodigo map[string]float64
	datosMedidosPorEstacion  map[string]map[Hora]DatosMedidos
	mantoNievePorCumbre      map[string]map[Dia]MantoNieve
}
