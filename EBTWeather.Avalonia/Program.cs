/*
  EBT Weather
  (C) Copyright 2026, Eric Bergman-Terrell

  This file is part of EBT Weather.

  EBT Weather is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  EBT Weather is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with EBT Weather.  If not, see <http://www.gnu.org/licenses/>.
*/

using Avalonia;
using System;
using System.IO;
using System.Reflection;
using Avalonia.Logging;
using log4net;
using log4net.Config;

namespace EBTWeather.Avalonia;

sealed class Program
{
    private static readonly ILog Log = LogManager.GetLogger(typeof(Program));

    // Initialization code. Don't use any Avalonia, third-party APIs or any
    // SynchronizationContext-reliant code before AppMain is called: things aren't initialized
    // yet and stuff might break.
    [STAThread]
    public static void Main(string[] args)
    {
        var logRepository = LogManager.GetRepository(Assembly.GetEntryAssembly()!);
        
        // Specify full path of the log4net.config file. Otherwise the config file may not be loaded, depending on the
        // current directory.
        var log4NetConfigPath = $"{AppContext.BaseDirectory}log4net.config";
        XmlConfigurator.Configure(logRepository, new FileInfo(log4NetConfigPath));

        Log.Info("App Launched");
        
        BuildAvaloniaApp()
            .StartWithClassicDesktopLifetime(args);
    }

    // Avalonia configuration, don't remove; also used by visual designer.
    private static AppBuilder BuildAvaloniaApp()
    {
        var builder = AppBuilder.Configure<App>();

        builder
            .UsePlatformDetect()
            .LogToTrace(LogEventLevel.Verbose)
            .WithInterFont()
            .LogToTrace();

        if (OperatingSystem.IsLinux() && 
            !string.IsNullOrEmpty(Environment.GetEnvironmentVariable("WAYLAND_DISPLAY")))
        {
            Log.Info("Using Wayland");

            builder.UseWayland();
        }

        return builder;
    }
}