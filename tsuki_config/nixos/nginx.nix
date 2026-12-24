{...}:
{
services.nginx = {
     enable = false;

     virtualHosts."localhost" = {
        listen = [{
          addr = "0.0.0.0";
          port = 80;
        }];

        locations."/hls/" = {
          extraConfig = ''
            types {
              application/vnd.apple.mpegurl m3u8;
              video/mp2t ts;
            }
            alias /tmp/hls/;
            add_header Cache-Control no-cache;
            add_header Access-Control-Allow-Origin * always;
            add_header Access-Control-Allow-Methods "GET, OPTIONS" always;
            add_header Access-Control-Allow-Headers "*" always;
            autoindex on;
          '';
        };

        locations."/vod/" = {
          extraConfig = ''
            types {
              application/vnd.apple.mpegurl m3u8;
              video/mp2t ts;
            }
            alias /var/www/hls/;
            add_header Cache-Control no-cache;
            add_header Access-Control-Allow-Origin *;
            autoindex on;
          '';
        };

    };

      appendConfig = ''
        rtmp {
          server {
            listen 1935;
            chunk_size 4096;

            application live {
              live on;
              hls on;
              hls_path /tmp/hls;
              hls_fragment 3s;
              hls_playlist_length 60s;
              deny play all;
            }
          }
        }
      '';

   };

}
