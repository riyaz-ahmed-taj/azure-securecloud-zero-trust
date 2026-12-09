# Phase 5 – SecureCloud Application Deployment

## 1. Project Overview

**Project:** SecureCloud – Zero-Trust Azure Infrastructure  
**Phase:** 05 – Application Deployment  
**Platform:** Microsoft Azure  
**Operating System:** Ubuntu Server 22.04 LTS  
**Application:** Python Flask  
**Application Server:** Gunicorn  
**Service Manager:** systemd

### Objective

Deploy a Python Flask web application on an Azure Linux Virtual Machine and integrate it with Azure Blob Storage using a System-Assigned Managed Identity.

The application supports health monitoring, Azure Storage connectivity verification, file listing, file uploads and file downloads.

---

## 2. Infrastructure Details

| Component | Configuration |
|---|---|
| Virtual Machine | vm-securecloud-linux01 |
| Resource Group | rg-securecloud-vm |
| Operating System | Ubuntu Server 22.04 LTS |
| VM Size | Standard_B2ats_v2 |
| Application User | appoperator |
| Application Group | app-support |
| Application Directory | /opt/app-support |
| Python Version | 3.10.12 |
| Virtual Environment | /opt/app-support/venv |
| Application Framework | Flask 3.1.3 |
| Application Server | Gunicorn 27.0.1 |
| Application Port | 5000 |
| Binding Address | 127.0.0.1 |

---

## 3. Application Architecture

The application uses Azure Managed Identity to authenticate with Azure Blob Storage.

### Architecture Flow

1. User accesses the application through the Linux VM.
2. Gunicorn receives the application request.
3. Flask processes the request.
4. The application obtains an access token through the VM's System-Assigned Managed Identity.
5. Azure Storage validates the identity and RBAC permissions.
6. The application performs the requested Blob Storage operation.
7. The response is returned to the application user.

### Azure Storage Configuration

| Component | Configuration |
|---|---|
| Storage Account | scsecureclouddata01 |
| Container | app-data |
| Storage Tier | Hot |
| Replication | Standard LRS |
| Authentication | Managed Identity |
| VM Role | Storage Blob Data Contributor |
| User Role | Storage Blob Data Reader |
| Anonymous Blob Access | Disabled |
| Minimum TLS | 1.2 |

---

## 4. Application Features

The Flask application implements the following endpoints.

| Endpoint | Method | Purpose |
|---|---|---|
| `/` | GET | SecureCloud application dashboard |
| `/health` | GET | Application health verification |
| `/storage-test` | GET | Azure Storage connectivity test |
| `/files` | GET | List files in Blob Storage |
| `/upload` | POST | Upload text files to Blob Storage |
| `/download/<filename>` | GET | Download files from Blob Storage |

### Upload Security Controls

- Maximum upload size: 1 MB.
- Only `.txt` files are accepted.
- Filename sanitization using `secure_filename`.
- Existing files cannot be overwritten.
- Blob container remains private.

---

## 5. Linux Application Security

A dedicated Linux service account was created.

**Application user:** appoperator

**Group:** app-support

The application directory is:

`/opt/app-support`

The application runs under the dedicated `appoperator` account rather than the administrative `azureuser` account.

The application user does not have sudo privileges.

This provides separation between administrative access and application execution.

---

## 6. Gunicorn Configuration

Gunicorn is used as the production-style WSGI application server.

Configuration:

- Workers: 1
- Binding: 127.0.0.1:5000
- Timeout: 60 seconds
- Application: app:app

The application is bound to localhost and is not directly exposed to external network connections.

---

## 7. systemd Service Configuration

A permanent Linux service was created:

`/etc/systemd/system/securecloud.service`

Service configuration:

```ini
[Unit]
Description=SecureCloud Flask Application
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=appoperator
Group=app-support
WorkingDirectory=/opt/app-support
Environment=PYTHONUNBUFFERED=1
ExecStart=/opt/app-support/venv/bin/gunicorn --workers 1 --bind 127.0.0.1:5000 --timeout 60 app:app
Restart=on-failure
RestartSec=5

[Install]
WantedBy=multi-user.target
```

### Service Management Commands

Check service status:

```bash
sudo systemctl status securecloud.service
```

Start service:

```bash
sudo systemctl start securecloud.service
```

Stop service:

```bash
sudo systemctl stop securecloud.service
```

Restart service:

```bash
sudo systemctl restart securecloud.service
```

Enable automatic startup:

```bash
sudo systemctl enable securecloud.service
```

View application logs:

```bash
sudo journalctl -u securecloud.service -n 50 --no-pager
```

---

## 8. Application Testing and Verification

The following tests were successfully completed.

| Test | Result |
|---|---|
| Flask application dashboard | PASS |
| Application health endpoint | PASS |
| Managed Identity authentication | PASS |
| Azure Blob Storage connectivity | PASS |
| Blob file listing | PASS |
| File upload | PASS |
| File download | PASS |
| Gunicorn execution | PASS |
| systemd service startup | PASS |
| Application verification through systemd | PASS |

### Example Health Check

```bash
curl http://127.0.0.1:5000/health
```

Expected response:

```json
{
  "application": "SecureCloud Portal",
  "status": "healthy"
}
```

### Storage Connectivity Test

```bash
curl http://127.0.0.1:5000/storage-test
```

Expected status: connected.

Authentication method: Managed Identity.

### Blob Listing Test

```bash
curl http://127.0.0.1:5000/files
```

Successfully verified the uploaded files, including:

- securecloud-test.txt
- webapp-test.txt

### File Download Test

```bash
curl -o ~/service-download-test.txt \
http://127.0.0.1:5000/download/webapp-test.txt
```

The downloaded file was verified successfully.

---

## 9. Security Considerations and Current Limitations

The following security improvements remain part of the project roadmap:

1. Implement application-level authentication.
2. Implement CSRF protection for upload operations.
3. Introduce secure secret management.
4. Configure private application access through Tailscale.
5. Review NSG rules and network segmentation.
6. Perform additional application security testing.
7. Review storage network access restrictions.

**Current security boundary:** Gunicorn listens only on 127.0.0.1:5000. Application authentication has not yet been implemented. The application is not intended for public or untrusted user access at this stage.

---

## 10. Phase 5 Completion Summary

Successfully deployed a Python Flask application on an Azure Linux VM using Gunicorn and systemd.

Integrated Azure Blob Storage through a System-Assigned Managed Identity, avoiding storage account keys in the application authentication flow.

Implemented and tested file upload, listing and download functionality.

Configured a dedicated Linux application account and automatic service startup.

**Phase 5 Status: COMPLETED**

**Next Phase:** Phase 6 – Network and Security Controls.

---

**Project:** SecureCloud – Zero-Trust Azure Infrastructure  
**GitHub Repository:** azure-securecloud-zero-trust