using Wlniao;
using System.IO;
var cfg = XCore.Init(args);
if (cfg != null)
{
    var http = new Http { ServerName = "wlnas/1.0", ListenPort = cfg.GetInt32("Port", 4000) };
    var webroot = Path.Combine(XCore.StartupRoot, "wwwroot");
    http.Handler = new System.Action<Http.Context>((ctx) =>
    {
        var reqFile = Path.Combine(webroot, ctx.Path.Trim('/'));
        ctx.ResponseHeaders.TryAdd("Access-Control-Allow-Origin", "*");
        if (File.Exists(reqFile))
        {
            //文件已存在时，直接输出文件
            ctx.ContentType = MimeMapping.GetMimeMapping(reqFile);
            ctx.Response = File.ReadAllBytes(reqFile);
        }
        else
        {
            //直接输出index.html文件
            ctx.ContentType = "text/html";
            ctx.Response = File.ReadAllBytes(Path.Combine(webroot, "index.html"));
        }
    });
    http.Start();
}