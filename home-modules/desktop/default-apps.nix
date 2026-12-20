{ pkgs, lib, ... }:

# Default handlers (HM owns ~/.config/mimeapps.list; edits via "Open With > Always" won't persist).
# Images -> Noctalia's viewer (annotator); GIFs -> Loupe since Noctalia only shows the first frame.
let
  assoc = app: types: lib.genAttrs types (_: app);

  browser = "zen.desktop";
  video = "mpv.desktop";
  image = "dev.noctalia.Noctalia.Annotator.desktop";
  gif = "org.gnome.Loupe.desktop";
  files = "dev.noctalia.luciole.desktop";
in
{
  home.packages = [ pkgs.loupe ];

  xdg.mimeApps = {
    enable = true;
    defaultApplications = lib.mergeAttrsList [
      (assoc browser [
        "text/html"
        "application/xhtml+xml"
        "application/x-extension-htm"
        "application/x-extension-html"
        "application/x-extension-shtml"
        "application/x-extension-xhtml"
        "application/x-extension-xht"
        "application/pdf"
        "x-scheme-handler/http"
        "x-scheme-handler/https"
        "x-scheme-handler/about"
        "x-scheme-handler/unknown"
        "x-scheme-handler/chrome"
      ])
      (assoc video [
        "video/mp4"
        "video/x-matroska"
        "video/mkv"
        "video/webm"
        "video/quicktime"
        "video/x-msvideo"
        "video/avi"
        "video/vnd.avi"
        "video/x-flv"
        "video/x-ms-wmv"
        "video/mpeg"
        "video/ogg"
        "video/mp2t"
        "video/3gpp"
        "video/3gpp2"
        "video/x-m4v"
        "video/x-ogm+ogg"
        "video/x-theora+ogg"
        "application/x-matroska"
        # audio: mpv's mpris script hooks it into Noctalia's media controls
        "audio/mpeg"
        "audio/mp3"
        "audio/x-mp3"
        "audio/flac"
        "audio/x-flac"
        "audio/ogg"
        "audio/x-vorbis+ogg"
        "audio/opus"
        "audio/x-opus+ogg"
        "audio/wav"
        "audio/x-wav"
        "audio/vnd.wave"
        "audio/aac"
        "audio/x-aac"
        "audio/mp4"
        "audio/m4a"
        "audio/x-m4a"
        "audio/x-matroska"
        "audio/webm"
        "audio/aiff"
        "audio/x-aiff"
        "audio/x-ms-wma"
        "audio/x-ape"
        "audio/x-wavpack"
        "audio/ac3"
        "audio/x-mpegurl"
        "audio/x-scpls"
      ])
      (assoc image [
        "image/png"
        "image/jpeg"
        "image/jxl"
        "image/webp"
        "image/bmp"
        "image/svg+xml"
        "image/qoi"
        "image/x-tga"
        "image/vnd.microsoft.icon"
        "image/x-portable-anymap"
        "image/x-portable-graymap"
        "image/x-portable-pixmap"
      ])
      { "image/gif" = gif; }
      { "inode/directory" = files; }
      { "x-scheme-handler/discord" = "vesktop.desktop"; } # was set imperatively by Vesktop
    ];
  };
}
