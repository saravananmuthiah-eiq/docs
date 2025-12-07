# RPA Assistant - Administrator Guide

**Deployment, Configuration, and Management Guide for IT Administrators**

---

## Table of Contents

1. [Overview](#overview)
2. [System Requirements](#system-requirements)
3. [Installation & Deployment](#installation--deployment)
4. [Server Configuration](#server-configuration)
5. [User Management](#user-management)
6. [Security Configuration](#security-configuration)
7. [Monitoring & Logging](#monitoring--logging)
8. [Troubleshooting](#troubleshooting)
9. [Maintenance](#maintenance)
10. [Best Practices](#best-practices)

---

## Overview

### What is RPA Assistant?

RPA Assistant is a lightweight client application that enables end users to run automation workflows without requiring the full RPA Bot Studio development environment. It provides:

- **Simplified UI**: User-friendly interface for non-technical users
- **Workflow Execution**: Run pre-built automations on-demand
- **Scheduling**: Set up reminders for automated workflow execution
- **Monitoring**: Track workflow execution status and history
- **Integration**: Connects to RPA Platform server for centralized management

### Architecture Components

```
???????????????????????????????????????????????
?  RPA Platform Server (OpenFlow)       ?
?  - User Authentication    ?
?  - Workflow Management        ?
?  - License Validation       ?
?  - WebSocket Communication       ?
???????????????????????????????????????????????
              ? WSS / HTTPS
  ?
???????????????????????????????????????????????
?  RPA Assistant (Client)         ?
?  - Local Workflow Cache  ?
?  - Execution Engine           ?
?  - User Interface          ?
?  - Reminder System      ?
???????????????????????????????????????????????
```

### Target Use Cases

- **Attended Automation**: Run workflows with user interaction
- **On-Demand Execution**: Launch automations as needed
- **Scheduled Tasks**: Automated execution via reminders
- **Monitoring**: Track workflow execution and results
- **Quick Access**: System tray integration for instant access

---

## System Requirements

### Minimum Requirements

**Client Workstation**:
- **OS**: Windows 10 (64-bit) or later
- **Processor**: Intel Core i3 / AMD equivalent
- **RAM**: 4 GB
- **Storage**: 500 MB free space
- **Display**: 1366 x 768 resolution
- **Network**: Stable internet connection (minimum 1 Mbps)

**Software Dependencies**:
- **.NET Framework**: 4.8.1 or later
- **Visual C++ Redistributable**: 2015-2022 (x64)
- **Windows PowerShell**: 5.1 or later (pre-installed on Windows 10+)

### Recommended Requirements

**Client Workstation**:
- **OS**: Windows 11 (64-bit)
- **Processor**: Intel Core i5 / AMD Ryzen 5 or better
- **RAM**: 8 GB or more
- **Storage**: 2 GB free space (SSD recommended)
- **Display**: 1920 x 1080 or higher
- **Network**: Broadband connection (minimum 5 Mbps)

**Server Infrastructure**:
- **RPA Platform Server**: Version 6.0 or later
- **Database**: MongoDB, SQL Server, or PostgreSQL
- **Web Server**: IIS, Nginx, or Apache with WebSocket support
- **SSL Certificate**: Valid certificate for WSS connections

### Network Requirements

**Firewall Rules**:
- **Outbound**:
  - Port 443 (HTTPS) - Server API communication
  - Port 443 (WSS) - WebSocket real-time updates
  - Port 80 (HTTP) - Optional, redirect to HTTPS

**Proxy Configuration**:
- Proxy authentication support
- WebSocket protocol support
- Certificate validation through proxy

**Bandwidth Estimation**:
- Initial workflow download: ~1-5 MB per workflow
- Real-time communication: ~10 KB/minute
- Workflow execution: Varies by workflow (typically 100 KB - 10 MB)

---

## Installation & Deployment

### Installation Methods

#### 1. **Interactive Installation**

**Steps**:
1. Download `RPAAssistantSetup.exe` from distribution portal
2. Run installer as Administrator
3. Follow installation wizard:
   - Accept license agreement
   - Choose installation directory (default: `C:\Program Files\RPAAssistant\`)
   - Select shortcuts (Desktop, Start Menu)
   - Click Install
4. Application launches automatically after installation

**Installation Paths**:
- **Application**: `C:\Program Files\RPAAssistant\`
- **User Data**: `%AppData%\RPAAssistant\`
- **Logs**: `%AppData%\RPAAssistant\Logs\`
- **Projects Cache**: `%AppData%\RPAAssistant\Projects\`

#### 2. **Silent Installation (MSI)**

**Command Line**:
```powershell
# Basic silent install
msiexec /i RPAAssistant.msi /quiet /norestart

# With logging
msiexec /i RPAAssistant.msi /quiet /norestart /l*v install.log

# Custom installation directory
msiexec /i RPAAssistant.msi /quiet INSTALLDIR="C:\Apps\RPAAssistant"

# No desktop shortcut
msiexec /i RPAAssistant.msi /quiet ADDDESKTOPICON=0
```

**MSI Properties**:
| Property | Description | Default |
|----------|-------------|---------|
| `INSTALLDIR` | Installation directory | `C:\Program Files\RPAAssistant` |
| `ADDDESKTOPICON` | Create desktop shortcut | `1` (Yes) |
| `ADDSTARTMENU` | Add to Start Menu | `1` (Yes) |
| `AUTOSTART` | Launch on Windows startup | `0` (No) |
| `SERVERURL` | Pre-configure server URL | Empty |
| `ORGNAME` | Pre-configure organization | Empty |

#### 3. **Group Policy Deployment**

**Steps**:
1. Copy MSI to network share: `\\server\software\RPAAssistant\RPAAssistant.msi`
2. Open Group Policy Management Console
3. Create or edit GPO
4. Navigate to: **Computer Configuration** > **Policies** > **Software Settings** > **Software Installation**
5. Right-click > **New** > **Package**
6. Select MSI file from network share
7. Choose deployment method:
   - **Assigned**: Installs automatically
   - **Published**: Available in Software Center
8. Configure installation options in Properties
9. Link GPO to target OU
10. Force update: `gpupdate /force` on client machines

**MST Transform File** (for customization):
```powershell
# Create transform
msiexec /i RPAAssistant.msi /qb TRANSFORMS=custom.mst
```

#### 4. **SCCM/Intune Deployment**

**SCCM Package**:
1. Create Application in SCCM Console
2. Add Deployment Type: MSI
3. Configure detection method:
   - File: `C:\Program Files\RPAAssistant\RPAAssistant.exe`
   - Version: Match installer version
4. Set install command: `msiexec /i RPAAssistant.msi /quiet`
5. Set uninstall command: `msiexec /x {PRODUCT-GUID} /quiet`
6. Deploy to collection

**Intune Package**:
1. Upload MSI to Intune
2. Configure app information
3. Set installation command line
4. Configure detection rules
5. Assign to user/device groups

---

## Server Configuration

### RPA Platform Server Setup

#### 1. **WebSocket Configuration**

**Server-Side Requirements**:
- WebSocket support enabled
- SSL/TLS certificate configured
- CORS policy configured (if applicable)
- Session management enabled

**IIS Configuration** (Windows Server):
```xml
<!-- web.config -->
<system.webServer>
  <webSocket enabled="true" />
  <handlers>
    <add name="WebSocketHandler" 
         path="ws" verb="*" 
      type="WebSocketHandler" />
  </handlers>
</system.webServer>
```

**Nginx Configuration** (Linux):
```nginx
location /ws {
    proxy_pass http://backend;
    proxy_http_version 1.1;
    proxy_set_header Upgrade $http_upgrade;
    proxy_set_header Connection "upgrade";
    proxy_set_header Host $host;
    proxy_read_timeout 3600s;
}
```

#### 2. **Database Configuration**

**MongoDB Schema**:
```javascript
// Users collection
{
  _id: ObjectId,
  username: String,
  email: String,
  fullName: String,
_orgId: String,
  roles: [String],
  _acl: [Object]
}

// Workflows collection
{
  _id: ObjectId,
  name: String,
  projectid: ObjectId,
  publishId: String,
  Xaml: String,
  status: String,
  _acl: [Object]
}

// Projects collection
{
  _id: ObjectId,
  name: String,
  dependencies: Object,
  _acl: [Object]
}
```

#### 3. **Authentication Configuration**

**JWT Token Settings**:
```json
{
  "JwtSettings": {
    "SecretKey": "your-secret-key-min-32-chars",
    "Issuer": "RPAPlatform",
    "Audience": "RPAAssistant",
    "ExpirationMinutes": 1440,
    "RefreshTokenExpirationDays": 30
}
}
```

**OAuth 2.0 Providers**:

**Microsoft Azure AD**:
```json
{
  "AzureAd": {
    "Instance": "https://login.microsoftonline.com/",
    "TenantId": "your-tenant-id",
    "ClientId": "your-client-id",
    "ClientSecret": "your-client-secret",
    "CallbackPath": "/signin-oidc"
  }
}
```

**Google Sign-In**:
```json
{
  "Google": {
 "ClientId": "your-client-id.apps.googleusercontent.com",
    "ClientSecret": "your-client-secret"
  }
}
```

---

## User Management

### User Provisioning

#### 1. **Manual User Creation**

**Via Admin Portal**:
1. Log in to RPA Platform admin console
2. Navigate to **Users** > **Add New User**
3. Enter user details:
   - Username
   - Email
   - Full name
   - Organization
   - Roles
4. Set initial password or send invitation email
5. Configure permissions (ACL)

#### 2. **Bulk User Import**

**CSV Format**:
```csv
Username,Email,FullName,OrgId,Roles,Password
john.doe,john.doe@company.com,John Doe,org123,User,TempPass123!
jane.smith,jane.smith@company.com,Jane Smith,org123,User;Admin,TempPass456!
```

**PowerShell Import Script**:
```powershell
$users = Import-Csv "users.csv"
foreach ($user in $users) {
    $body = @{
        username = $user.Username
    email = $user.Email
        fullName = $user.FullName
        _orgId = $user.OrgId
        roles = $user.Roles -split ";"
      password = $user.Password
    } | ConvertTo-Json

    Invoke-RestMethod -Uri "https://server/api/users" `
 -Method Post `
         -Body $body `
          -ContentType "application/json" `
        -Headers @{ Authorization = "Bearer $token" }
}
```

#### 3. **Active Directory Integration**

**LDAP Authentication**:
```json
{
  "LdapSettings": {
    "Server": "ldap://dc.company.com",
    "Port": 389,
    "BaseDN": "DC=company,DC=com",
    "UserDNTemplate": "CN={0},OU=Users,DC=company,DC=com",
    "GroupDNTemplate": "CN={0},OU=Groups,DC=company,DC=com"
  }
}
```

**Group Sync**:
- Map AD groups to RPA roles
- Automatic group membership sync
- Periodic sync interval (e.g., hourly)

### Role-Based Access Control (RBAC)

**Standard Roles**:

| Role | Permissions |
|------|-------------|
| **User** | Execute workflows, view own history |
| **Power User** | Execute + configure workflows, create reminders |
| **Developer** | Create and modify workflows (requires Studio) |
| **Admin** | Full system access, user management |
| **Auditor** | Read-only access to all logs and history |

**Custom Roles**:
```json
{
  "RoleName": "FinanceUser",
  "Permissions": [
    "workflow.execute",
    "workflow.view",
    "project.finance.access"
  ],
  "Restrictions": [
    "workflow.hr.deny",
    "workflow.it.deny"
  ]
}
```

### Workflow Permissions (ACL)

**Access Control List Structure**:
```json
{
  "_acl": [
    {
      "_id": "user123",
      "name": "john.doe",
   "right": 3  // 1=Read, 2=Update, 4=Invoke, 8=Delete
    },
    {
      "_id": "role_finance",
      "name": "Finance",
 "right": 5  // Read + Invoke
    }
  ]
}
```

**Rights Mapping**:
- **1 (Read)**: View workflow details
- **2 (Update)**: Modify workflow (requires Studio)
- **4 (Invoke)**: Execute workflow
- **8 (Delete)**: Remove workflow
- **Combine**: Add values (e.g., 7 = Read + Update + Invoke)

---

## Security Configuration

### Client Security Settings

#### 1. **Configuration File Encryption**

**Encrypt Sensitive Data**:
```powershell
# PowerShell script to encrypt config values
$secureString = ConvertTo-SecureString "MyPassword" -AsPlainText -Force
$encrypted = ConvertFrom-SecureString $secureString
Set-Content "encrypted_password.txt" $encrypted
```

**AgentConfig Security**:
- Passwords: AES-256 encryption
- JWT tokens: Encrypted in config file
- User objects: Serialized and encrypted

#### 2. **Network Security**

**Force HTTPS**:
```json
{
  "NetworkSettings": {
    "EnforceSSL": true,
    "AllowInsecureCertificates": false,
    "CertificateValidation": "Strict"
  }
}
```

**Certificate Pinning**:
```json
{
  "CertificatePinning": {
    "Enabled": true,
    "Thumbprints": [
      "1234567890ABCDEF1234567890ABCDEF12345678",
      "FEDCBA0987654321FEDCBA0987654321FEDCBA09"
    ]
  }
}
```

#### 3. **Audit Logging**

**Enable Comprehensive Logging**:
```json
{
  "LogSettings": {
    "LogLevel": "Information",
    "EnableAuditLog": true,
    "AuditLogPath": "%AppData%\\RPAAssistant\\Logs\\Audit\\",
    "RetentionDays": 90,
    "LogToServer": true,
    "ServerLogEndpoint": "https://server/api/logs"
  }
}
```

**Audited Events**:
- User login/logout
- Workflow execution (start, end, error)
- Configuration changes
- Permission denied attempts
- File access/modifications

---

## Monitoring & Logging

### Client-Side Monitoring

#### 1. **Application Logs**

**Log Locations**:
- **Application Log**: `%AppData%\RPAAssistant\Logs\RPA_YYYY-MM-DD.log`
- **Error Log**: `%AppData%\RPAAssistant\Logs\Error_YYYY-MM-DD.log`
- **Audit Log**: `%AppData%\RPAAssistant\Logs\Audit\Audit_YYYY-MM-DD.log`

**Log Rotation**:
- Daily rotation
- Retention: 30 days (configurable)
- Compression: Older logs automatically compressed
- Cleanup: Auto-delete logs older than retention period

**Log Levels**:
```
[2025-01-15 10:30:45.123] [DEBUG] WorkflowEngine - Starting workflow: DataEntry
[2025-01-15 10:30:46.456] [INFO] AssistantWindow - User john.doe logged in
[2025-01-15 10:30:50.789] [WARNING] NetworkManager - Slow network detected
[2025-01-15 10:31:00.012] [ERROR] WorkflowEngine - Failed to execute: File not found
[2025-01-15 10:31:05.345] [CRITICAL] DatabaseManager - Database connection lost
```

#### 2. **Performance Metrics**

**Collect via PowerShell**:
```powershell
# Get RPA Assistant process info
$process = Get-Process RPAAssistant -ErrorAction SilentlyContinue
if ($process) {
    [PSCustomObject]@{
    ProcessName = $process.Name
        CPU_Percent = $process.CPU
        Memory_MB = [math]::Round($process.WorkingSet64 / 1MB, 2)
   Threads = $process.Threads.Count
        StartTime = $process.StartTime
        Uptime = (Get-Date) - $process.StartTime
    }
}
```

**Metrics to Monitor**:
- CPU usage (%)
- Memory consumption (MB)
- Thread count
- Network I/O (bytes sent/received)
- Workflow execution time
- Error rate

#### 3. **Health Checks**

**Monitoring Script**:
```powershell
# Check if RPA Assistant is running
$running = Get-Process RPAAssistant -ErrorAction SilentlyContinue
if (-not $running) {
    Write-Host "RPA Assistant is not running" -ForegroundColor Red
 # Send alert or auto-restart
}

# Check connectivity to server
$wsurl = (Get-Content "$env:APPDATA\RPAAssistant\config.json" | ConvertFrom-Json).wsurl
$pingResult = Test-NetConnection -ComputerName ($wsurl -replace 'wss://|/.*', '') -Port 443
if (-not $pingResult.TcpTestSucceeded) {
    Write-Host "Cannot reach server" -ForegroundColor Red
}

# Check for recent errors
$errorLog = Get-Content "$env:APPDATA\RPAAssistant\Logs\Error_$(Get-Date -Format yyyy-MM-dd).log" -ErrorAction SilentlyContinue | Select-String "ERROR|CRITICAL"
if ($errorLog) {
    Write-Host "Recent errors detected: $($errorLog.Count)" -ForegroundColor Yellow
}
```

### Server-Side Monitoring

#### 1. **Centralized Logging**

**Log Aggregation**:
- Collect client logs on server
- ELK Stack (Elasticsearch, Logstash, Kibana)
- Splunk
- Azure Monitor / Application Insights

**Example Logstash Config**:
```ruby
input {
  tcp {
    port => 5000
    codec => json_lines
  }
}

filter {
  if [source] == "RPAAssistant" {
mutate {
      add_field => { "log_type" => "rpa_assistant" }
    }
  }
}

output {
  elasticsearch {
    hosts => ["localhost:9200"]
    index => "rpa-assistant-%{+YYYY.MM.dd}"
  }
}
```

#### 2. **Dashboard & Alerts**

**Key Metrics Dashboard**:
- Active users (current sessions)
- Workflow executions (per hour/day)
- Success/failure rate
- Average execution time
- Error trends
- Most used workflows
- System resource utilization

**Alert Conditions**:
- Error rate > 10% for 5 minutes
- Workflow execution time > threshold
- Multiple failed logins (potential security issue)
- Server connectivity issues
- License limit approaching

---

## Troubleshooting

### Common Issues

#### 1. **Connection Issues**

**Symptom**: "Cannot connect to server" error

**Diagnostics**:
```powershell
# Check network connectivity
Test-NetConnection -ComputerName server.company.com -Port 443

# Verify DNS resolution
Resolve-DnsName server.company.com

# Test WebSocket endpoint
curl -i -N -H "Connection: Upgrade" `
     -H "Upgrade: websocket" `
     -H "Sec-WebSocket-Version: 13" `
 -H "Sec-WebSocket-Key: test" `
     https://server.company.com/ws
```

**Solutions**:
- Verify firewall rules allow outbound 443
- Check proxy configuration
- Validate SSL certificate
- Ensure server URL is correct in config
- Verify server is running and accessible

#### 2. **Authentication Failures**

**Symptom**: "Invalid credentials" or "Authentication failed"

**Diagnostics**:
```powershell
# Check config file
Get-Content "$env:APPDATA\RPAAssistant\config.json" | ConvertFrom-Json | Select username, organizationName

# Test credentials via API
$body = @{
  username = "john.doe"
    password = "password"
    organizationName = "MyCompany"
} | ConvertTo-Json

Invoke-RestMethod -Uri "https://server/api/auth/login" `
 -Method Post `
                -Body $body `
           -ContentType "application/json"
```

**Solutions**:
- Verify username and organization name
- Reset password via admin portal
- Check user account is not disabled/locked
- Validate organization name spelling
- Ensure account has correct roles/permissions

#### 3. **Workflow Execution Errors**

**Symptom**: Workflow fails immediately or during execution

**Diagnostics**:
1. Check error message in Failed Workflows section
2. Review log file: `%AppData%\RPAAssistant\Logs\RPA_*.log`
3. Verify workflow permissions (ACL)
4. Check workflow status (Active vs Disabled)
5. Validate required dependencies installed

**Solutions**:
- **"Access Denied"**: Grant invoke permission
- **"File Not Found"**: Ensure required files exist
- **"Timeout"**: Increase workflow timeout setting
- **"Invalid Parameter"**: Check configured input values
- **"Missing Dependency"**: Install required NuGet packages

#### 4. **Performance Issues**

**Symptom**: Slow execution, UI freezing, high CPU/memory

**Diagnostics**:
```powershell
# Monitor resource usage
Get-Process RPAAssistant | Select CPU, WorkingSet, Threads

# Check for memory leaks
$process = Get-Process RPAAssistant
$initialMemory = $process.WorkingSet64
Start-Sleep 300  # Wait 5 minutes
$currentMemory = (Get-Process RPAAssistant).WorkingSet64
if ($currentMemory -gt ($initialMemory * 1.5)) {
    Write-Host "Potential memory leak detected"
}
```

**Solutions**:
- Close unused workflows
- Reduce concurrent workflow executions
- Clear workflow history/cache
- Restart application
- Increase system RAM
- Check for resource-intensive workflows

---

## Maintenance

### Regular Maintenance Tasks

#### 1. **Daily Tasks**

- **Monitor System Health**: Check dashboard for errors
- **Review Error Logs**: Investigate any critical errors
- **Check Connectivity**: Ensure all clients connected
- **Verify Backups**: Confirm database backups completed

#### 2. **Weekly Tasks**

- **Review Performance**: Check execution times, success rates
- **Clean Up Logs**: Archive or delete old logs
- **Update Statistics**: Generate usage reports
- **Security Review**: Check for suspicious activities

#### 3. **Monthly Tasks**

- **User Access Review**: Audit user permissions
- **License Compliance**: Verify license utilization
- **Update Documentation**: Keep runbooks current
- **Capacity Planning**: Review growth trends
- **Software Updates**: Apply patches and updates

### Update Management

#### 1. **Client Updates**

**Automatic Updates** (via Server):
```json
{
  "UpdateSettings": {
    "AutoUpdate": true,
    "UpdateCheckInterval": 1440,  // minutes
    "UpdateSource": "https://server/updates/",
    "RequireApproval": true,
    "UpdateWindow": "2:00-4:00"  // Maintenance window
  }
}
```

**Manual Update Process**:
1. Download new installer from server
2. Notify users of planned maintenance
3. Deploy via Group Policy or SCCM
4. Verify installation on test machines first
5. Roll out to production in phases
6. Monitor for issues post-deployment

**Rollback Procedure**:
```powershell
# Uninstall current version
msiexec /x RPAAssistant.msi /quiet

# Install previous version
msiexec /i RPAAssistant_previous.msi /quiet
```

#### 2. **Server Updates**

**Pre-Update Checklist**:
- [ ] Full database backup
- [ ] Test update in staging environment
- [ ] Review release notes
- [ ] Schedule maintenance window
- [ ] Notify users of downtime

**Update Steps**:
1. Stop RPA Platform services
2. Backup configuration files
3. Apply updates
4. Run database migrations
5. Update configuration if needed
6. Start services
7. Verify functionality
8. Monitor logs for errors

### Backup & Recovery

#### 1. **Client Data Backup**

**What to Backup**:
- Configuration: `%AppData%\RPAAssistant\config.json`
- Databases: `%AppData%\RPAAssistant\*.db`
- Logs: `%AppData%\RPAAssistant\Logs\` (optional)
- Projects: `%AppData%\RPAAssistant\Projects\` (optional, can re-sync from server)

**Backup Script**:
```powershell
$backupPath = "\\server\backups\RPAAssistant\$env:USERNAME\$(Get-Date -Format yyyy-MM-dd)"
New-Item -Path $backupPath -ItemType Directory -Force

$sourcePath = "$env:APPDATA\RPAAssistant"
Copy-Item "$sourcePath\config.json" $backupPath
Copy-Item "$sourcePath\*.db" $backupPath
```

#### 2. **Server Data Backup**

**Critical Data**:
- MongoDB/SQL database
- User authentication data
- Workflow definitions
- Configuration files
- SSL certificates

**Backup Strategy**:
- **Frequency**: Daily full backup, hourly incremental
- **Retention**: 30 days rolling, 1 year monthly snapshots
- **Location**: Off-site/cloud storage
- **Testing**: Monthly restore tests

**Example Backup Script** (MongoDB):
```bash
#!/bin/bash
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
mongodump --out /backup/mongodb_$TIMESTAMP
tar -czf /backup/mongodb_$TIMESTAMP.tar.gz /backup/mongodb_$TIMESTAMP
rm -rf /backup/mongodb_$TIMESTAMP
```

---

## Best Practices

### Deployment Best Practices

1. **Phased Rollout**
 - Pilot with small group first
   - Collect feedback and address issues
   - Gradually expand to larger groups
   - Monitor at each stage

2. **User Training**
   - Provide Quick Start Guide
   - Conduct training sessions
   - Create video tutorials
   - Establish help desk support

3. **Documentation**
   - Maintain installation runbooks
   - Document custom configurations
   - Keep contact lists updated
   - Create troubleshooting guides

### Security Best Practices

1. **Access Control**
   - Implement least privilege principle
   - Regular permission audits
   - Use role-based access control
   - Enforce strong password policies

2. **Network Security**
   - Use TLS 1.2 or higher
   - Implement certificate pinning
   - Regular security assessments
   - Monitor for suspicious activity

3. **Data Protection**
   - Encrypt sensitive data at rest
   - Use secure communication channels
   - Regular security patches
   - Implement data retention policies

### Performance Best Practices

1. **Resource Optimization**
   - Limit concurrent workflows
   - Clean up old logs regularly
   - Monitor resource usage
   - Optimize network bandwidth

2. **Scalability**
   - Plan for user growth
   - Monitor license usage
 - Scale server resources as needed
   - Use load balancing for high availability

3. **Maintenance**
   - Schedule regular maintenance windows
   - Keep software up to date
   - Monitor system health proactively
   - Document all changes

---

## Appendix

### A. Configuration File Reference

**Complete config.json Schema**:
```json
{
  "wsurl": "wss://server.company.com/ws",
  "organizationName": "MyCompany",
  "username": "john.doe@company.com",
  "password": [/* encrypted byte array */],
  "jwt": [/* encrypted JWT token */],
  "userobj": {
    "_id": "user123",
    "name": "john.doe",
    "fullName": "John Doe",
 "_orgId": "org123"
  },
  "access_token": "access_token_value",
  "culture": "en",
  "isAssistant": true,
  "isGroupByProjects": false,
  "notify_on_workflow_end": true,
  "notify_on_workflow_remote_end": false,
  "showloadingscreen": true,
  "cancelkey": "ctrl+shift+f12",
  "trackID": "",
  "files_pending_deletion": [],
  "log_debug": false,
  "log_warning": true,
  "log_verbose": false,
  "log_selector": false,
  "log_selector_verbose": false,
  "log_network": false,
  "log_activity": false,
  "log_output": true,
  "max_workflows": 1000,
  "theme": "Blue"
}
```

### B. Registry Keys

**Auto-Start Registry Key**:
```
HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run
Value Name: RPAAssistant
Value Data: "C:\Program Files\RPAAssistant\RPAAssistant.exe"
Type: REG_SZ
```

### C. Firewall Rules

**Windows Firewall Rules**:
```powershell
# Allow RPA Assistant outbound connections
New-NetFirewallRule -DisplayName "RPA Assistant - Outbound" `
    -Direction Outbound `
         -Program "C:\Program Files\RPAAssistant\RPAAssistant.exe" `
     -Action Allow `
     -Protocol TCP `
             -RemotePort 443

# Block if needed (for testing)
New-NetFirewallRule -DisplayName "RPA Assistant - Block" `
       -Direction Outbound `
   -Program "C:\Program Files\RPAAssistant\RPAAssistant.exe" `
   -Action Block
```

### D. Diagnostic Scripts

**Comprehensive Health Check**:
```powershell
# RPA Assistant Health Check Script
param(
    [switch]$Detailed
)

Write-Host "RPA Assistant Health Check" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan

# Check if process is running
$process = Get-Process RPAAssistant -ErrorAction SilentlyContinue
if ($process) {
    Write-Host "[?] Process Running" -ForegroundColor Green
    if ($Detailed) {
        Write-Host "   PID: $($process.Id)"
        Write-Host "   Memory: $([math]::Round($process.WorkingSet64/1MB, 2)) MB"
     Write-Host "   CPU Time: $($process.CPU) seconds"
    }
} else {
    Write-Host "[?] Process Not Running" -ForegroundColor Red
}

# Check configuration file
$configPath = "$env:APPDATA\RPAAssistant\config.json"
if (Test-Path $configPath) {
    Write-Host "[?] Configuration File Exists" -ForegroundColor Green
    try {
  $config = Get-Content $configPath | ConvertFrom-Json
     Write-Host "   Server: $($config.wsurl)"
        Write-Host "   Organization: $($config.organizationName)"
        Write-Host "   User: $($config.username)"
    } catch {
      Write-Host "[?] Configuration File Corrupted" -ForegroundColor Red
    }
} else {
    Write-Host "[?] Configuration File Missing" -ForegroundColor Red
}

# Check network connectivity
if ($config.wsurl) {
    $serverHost = $config.wsurl -replace 'wss://|/.*', ''
    $tcpTest = Test-NetConnection -ComputerName $serverHost -Port 443
    if ($tcpTest.TcpTestSucceeded) {
        Write-Host "[?] Server Reachable" -ForegroundColor Green
    } else {
        Write-Host "[?] Cannot Reach Server" -ForegroundColor Red
    }
}

# Check logs for recent errors
$logPath = "$env:APPDATA\RPAAssistant\Logs\RPA_$(Get-Date -Format yyyy-MM-dd).log"
if (Test-Path $logPath) {
    $errors = Get-Content $logPath | Select-String "ERROR|CRITICAL"
    if ($errors.Count -gt 0) {
        Write-Host "[?] $($errors.Count) Errors Found Today" -ForegroundColor Yellow
  if ($Detailed) {
            $errors | Select-Object -First 5 | ForEach-Object { Write-Host "   $_" }
      }
    } else {
   Write-Host "[?] No Errors Today" -ForegroundColor Green
    }
}

# Check disk space
$appDataDrive = (Get-Item $env:APPDATA).PSDrive.Name + ":"
$freeSpace = Get-PSDrive $appDataDrive[0] | Select-Object -ExpandProperty Free
$freeSpaceGB = [math]::Round($freeSpace / 1GB, 2)
if ($freeSpaceGB -lt 1) {
Write-Host "[?] Low Disk Space: $freeSpaceGB GB" -ForegroundColor Yellow
} else {
    Write-Host "[?] Disk Space OK: $freeSpaceGB GB free" -ForegroundColor Green
}

Write-Host "`nHealth Check Complete" -ForegroundColor Cyan
```

### E. Support Contacts

**Technical Support**:
- **Email**: support@company.com
- **Phone**: +1-xxx-xxx-xxxx
- **Portal**: https://support.company.com
- **Hours**: Monday-Friday, 9 AM - 5 PM EST

**Escalation Path**:
1. Level 1: Help Desk (basic issues)
2. Level 2: RPA Team (workflow issues)
3. Level 3: Engineering (critical bugs)

---

**End of Administrator Guide**

*This guide is intended for system administrators and IT professionals responsible for deploying and managing RPA Assistant. For end-user documentation, refer to the User Guide.*

---

© 2025 Your Organization. All rights reserved.
