FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y ghostscript imagemagick

RUN sed -i 's/rights="none" pattern="PDF"/rights="read|write" pattern="PDF"/' /etc/ImageMagick-6/policy.xml

# Install the script to /usr/local/bin so it's available system-wide
COPY scanned_pdf.sh /usr/local/bin/scanned_pdf.sh
RUN chmod +x /usr/local/bin/scanned_pdf.sh

# Set working directory where user files will be mounted
WORKDIR /app

CMD ["/usr/local/bin/scanned_pdf.sh"]
