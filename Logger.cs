using System;
using System.IO;

namespace TinyTTS;

internal static class AppLog
{
    private static readonly object Sync = new();
    private static readonly string LogDir = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "TinyTTS");
    private static readonly string LogPath = Path.Combine(LogDir, "tinytts.log");

    public static void Info(string message) => Write("INFO", message, null);

    public static void Error(string message, Exception? ex = null) => Write("ERROR", message, ex);

    private static void Write(string level, string message, Exception? ex)
    {
        try
        {
            lock (Sync)
            {
                Directory.CreateDirectory(LogDir);
                using var writer = new StreamWriter(LogPath, append: true);
                writer.WriteLine($"[{DateTime.Now:yyyy-MM-dd HH:mm:ss}] {level}: {message}");
                if (ex is not null)
                {
                    writer.WriteLine(ex.ToString());
                }
            }
        }
        catch
        {
            // Never crash due to logging.
        }
    }
}
