using almacen.Models;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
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

namespace almacen.Views
{
    /// <summary>
    /// Lógica de interacción para InventarioView.xaml
    /// </summary>
    public partial class InventarioView : UserControl
    {
        public ObservableCollection<Producto> Productos { get; } = new ObservableCollection<Producto>
        {
            new Producto { Nombre = "Tornillos M6", Cantidad = 500, Precio = 0.05m },
            new Producto { Nombre = "Taladro", Cantidad = 12, Precio = 59.90m }
        };
        public InventarioView()
        {
            InitializeComponent();
            DgProductos.ItemsSource = Productos;
        }
    }
}
