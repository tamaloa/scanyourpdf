# Welcome to ScanYourPDF!

This is my first open-source project so please, feel free to comment on anything that you think requires to be overwritten! The idea behind this software is to allow anyone to make their PDF look like it was scanned. Project is currently running version 1.0 on www.scanyourpdf.com

We were featured in HN for more than 12 hours on the front page! Thanks to everyone that commented and provided feedback on the project. We are currently working on implementing all of them. Feel free to drop of any comments!

[HN Post](https://news.ycombinator.com/item?id=23157408)




# Dependencies

Project requires ImageMagick and GhostScript. This will do the trick on Ubuntu:

```
sudo apt-get install ghostscript
sudo apt-get install imagemagick
```

This should work on macOS with [Homebrew](https://brew.sh/):

```
brew install ghostscript
brew install imagemagick
```

Then the usual virtualenv dance (this within your software directory):

```
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

On Ubuntu, PDF support in ImageMagick is disabled by default for security reasons. To "fix" this, change the line in `/etc/ImageMagick-6/policy.xml` from this:

```<policy domain="coder" rights="none" pattern="PDF" />```

To this:

```<policy domain="coder" rights="read|write" pattern="PDF" />```

Be warned that this may be insecure; use at your own risk.


# Gist
The document `scanned_pdf.sh` is a simple Gist with the two commands required to make the PDF look scanned in case you would like to run this program locally. To execute you need to make sure the dependencies have been correctly installed and then run:
```
chmod +x ./scanned_pdf.sh
```
This makes the script executable.

Usage:
```
./scanned_pdf.sh <filename_to_convert.pdf>
```
Example:
```
./scanned_pdf.sh scan.pdf
```
This will create `scan_scanned.pdf` in the same directory.

# Docker

Run the script from a Docker container as a simple utility. First, build the image:

```
docker build -t scanyourpdf .
```

Then use it from any directory by mounting your current directory:

```
docker run --rm -u $(id -u):$(id -g) -v "$PWD:/app" scanyourpdf scanned_pdf.sh yourfile.pdf
```

This will create `yourfile_scanned.pdf` in your current directory with your user permissions.

For convenience, add this shell function to your `.zshrc` (or `.bashrc`):

```bash
scanyourpdf() {
	docker run --rm -u "$(id -u):$(id -g)" -v "$PWD:/app" scanyourpdf scanned_pdf.sh "$@"
}
```

For zsh users, add this line right after the function to enable tab completion for PDF files:

```bash
compdef '_files -g "*.pdf"' scanyourpdf
```

Then simply use:

```
scanyourpdf document.pdf
```

Tab completion will now work for PDF files.
