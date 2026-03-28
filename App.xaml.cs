using Microsoft.UI.Xaml;
using System;

namespace TinyTTS;

public partial class App : Application
{
    private Window? _window;

    public App()
    {
        InitializeComponent();

        UnhandledException += (_, e) =>
        {
            AppLog.Error("Unhandled UI exception", e.Exception);
            e.Handled = false;
        };

        AppDomain.CurrentDomain.UnhandledException += (_, e) =>
        {
            AppLog.Error("Unhandled app-domain exception", e.ExceptionObject as Exception);
        };
    }

    protected override void OnLaunched(LaunchActivatedEventArgs args)
    {
        string[] launchArgs = string.IsNullOrWhiteSpace(args.Arguments)
            ? Array.Empty<string>()
            : args.Arguments.Split(' ', StringSplitOptions.RemoveEmptyEntries);

        _window = new MainWindow(launchArgs);
        _window.Activate();
    }
}
