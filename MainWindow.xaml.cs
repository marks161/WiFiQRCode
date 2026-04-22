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
using QRCoder;
using System.IO;
using System.Drawing;
using System.Drawing.Imaging;
using System.Windows.Interop;
using System;

namespace WiFiQRCodeGen;

/// <summary>
/// Interaction logic for MainWindow.xaml
/// </summary>
public partial class MainWindow : Window
{
    private Bitmap? _qrBitmap;

    public MainWindow()
    {
        InitializeComponent();
        securityComboBox.SelectedIndex = 0; // Default to WPA
    }

    private void GenerateButton_Click(object sender, RoutedEventArgs e)
    {
        string ssid = ssidTextBox.Text;
        string password = passwordTextBox.Text;
        string security = (securityComboBox.SelectedItem as ComboBoxItem)?.Content.ToString() ?? "WPA";

        string qrText = $"WIFI:S:{ssid};T:{security};P:{password};;";

        using (QRCodeGenerator qrGenerator = new QRCodeGenerator())
        {
            QRCodeData qrCodeData = qrGenerator.CreateQrCode(qrText, QRCodeGenerator.ECCLevel.Q);
            using (QRCode qrCode = new QRCode(qrCodeData))
            {
                _qrBitmap = qrCode.GetGraphic(20);
                BitmapImage bitmapImage = new BitmapImage();
                using (var memory = new MemoryStream())
                {
                    _qrBitmap.Save(memory, ImageFormat.Png);
                    memory.Position = 0;
                    bitmapImage.BeginInit();
                    bitmapImage.StreamSource = memory;
                    bitmapImage.CacheOption = BitmapCacheOption.OnLoad;
                    bitmapImage.EndInit();
                }
                qrImage.Source = bitmapImage;
                copyButton.IsEnabled = true;
            }
        }
    }

    private void CopyButton_Click(object sender, RoutedEventArgs e)
    {
        if (_qrBitmap != null)
        {
            var bitmapSource = Imaging.CreateBitmapSourceFromHBitmap(
                _qrBitmap.GetHbitmap(),
                IntPtr.Zero,
                Int32Rect.Empty,
                BitmapSizeOptions.FromEmptyOptions());

            Clipboard.SetImage(bitmapSource);
            MessageBox.Show("QR Code copied to clipboard!", "Success", MessageBoxButton.OK, MessageBoxImage.Information);
        }
    }
}