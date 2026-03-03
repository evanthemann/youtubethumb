# YouTube Thumbnail Generator

A simple PHP web app that generates YouTube-style thumbnails by overlaying bold, uppercase text onto an uploaded image. The image is resized to 1920x1080 and the text is rendered with a black shadow and yellow foreground using ImageMagick.

## How It Works

1. Open `index.php` in a browser (served via a PHP-capable web server).
2. Upload an image file.
3. Enter the text you want on the thumbnail.
4. Click "Generate Thumbnail" to produce the final image.

The generated thumbnail is saved to the `uploads/` directory and displayed in the browser.

## Requirements

- PHP (with file upload support enabled)
- A web server that can run PHP (e.g., Apache, Nginx, or `php -S localhost:8000`)
- ImageMagick (`convert` command must be available on the system PATH)
- The font file `NimbusSanL-Bol.otf` in the project root
