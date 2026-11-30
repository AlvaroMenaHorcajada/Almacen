using almacen.Views;
using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;

namespace almacen
{
    /// <summary>
    /// Interaction logic for MainWindow.xaml
    /// </summary>
    public partial class MainWindow : Window
    {
        private readonly InventarioView _inventario = new InventarioView();
        private readonly PedidosView _pedidos = new PedidosView();

        public MainWindow()
        {
            InitializeComponent();
            ContenidoPrincipal.Content = _inventario;
        }


        private void BtnInventario_Click(object sender, RoutedEventArgs e)
                   => ContenidoPrincipal.Content = _inventario;

        private void BtnPedidos_Click(object sender, RoutedEventArgs e)
            => ContenidoPrincipal.Content = _pedidos;

        private void BtnAnadir_Click(object sender, RoutedEventArgs e)
        {
            var ventana = new AnadirProductoWindow { Owner = this };
            if (ventana.ShowDialog() == true)
            {
                _inventario.Productos.Add(ventana.NuevoProducto);
                ContenidoPrincipal.Content = _inventario;
            }
        }
    }
}