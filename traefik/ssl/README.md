# SSL Certificates

## Step 1: Place Your Certificates

Place your SSL certificates in this directory:

- `server.crt` - Your SSL certificate file (from GoDaddy or other CA)
- `server.key` - Your SSL private key file

## Step 2: Enable Certificate Loading

After placing your certificates, edit the `../certificates.yml` file:

1. Uncomment the TLS configuration section
2. Make sure the paths point to your certificate files

Example of what to uncomment in `certificates.yml`:
```yaml
tls:
  stores:
    default:
      defaultCertificate:
        certFile: /configuration/ssl/server.crt
        keyFile: /configuration/ssl/server.key
```

## Step 3: Restart Traefik

After adding certificates and updating the configuration:
```bash
docker-compose restart traefik
```

## Certificate Requirements

- The certificate should be valid for your domain
- Both files should be in PEM format
- The private key should not be password protected
- Files should have proper permissions (readable by Docker)

## Certificate Sources

You can obtain SSL certificates from:
- GoDaddy
- Let's Encrypt
- CloudFlare
- Other Certificate Authorities

## Temporary Behavior

Until you add your certificates, Traefik will automatically generate 
temporary self-signed certificates for HTTPS functionality.

## Security Note

Do not commit your actual certificate files to version control.
They are included in .gitignore to keep them secure.
