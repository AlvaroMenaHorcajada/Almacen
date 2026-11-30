using almacen.Models;
using System;
using System.Collections.Generic;
using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Shapes;

namespace almacen
{
    /// <summary>
    /// Lógica de interacción para AnadirProductoWindow.xaml
    /// </summary>
    public partial class AnadirProductoWindow : Window
    {
        public Producto NuevoProducto { get; private set; }

        public AnadirProductoWindow()
        {
            InitializeComponent();
        }

        private void BtnAceptar_Click(object sender, RoutedEventArgs e)
        {
            if (string.IsNullOrWhiteSpace(TxtNombre.Text) ||
                !int.TryParse(TxtCantidad.Text, out int cantidad) ||
                !decimal.TryParse(TxtPrecio.Text, out decimal precio))
            {
                MessageBox.Show("Revisa los datos: nombre, cantidad (entero) y precio (número).",
                                "Datos no válidos", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            NuevoProducto = new Producto { Nombre = TxtNombre.Text.Trim(), Cantidad = cantidad, Precio = precio };
            DialogResult = true; // cierra la ventana
        }
    }
}
