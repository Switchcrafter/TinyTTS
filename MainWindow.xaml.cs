using Microsoft.UI.Xaml;

namespace TinyTTS;

public sealed partial class MainWindow : Window
{
    public MainWindow(string[] launchArgs)
    {
        InitializeComponent();
    }

    private void CloseButton_Click(object sender, RoutedEventArgs e)
    {
        Close();
    }
}
