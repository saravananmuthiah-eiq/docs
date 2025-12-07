# RPA Assistant - Feature Reference Guide

**Detailed technical reference for all RPA Assistant features**

---

## Table of Contents

1. [Authentication & Sign-In](#authentication--sign-in)
2. [Workflow Management](#workflow-management)
3. [Execution Engine](#execution-engine)
4. [Reminder System](#reminder-system)
5. [Keyboard Shortcuts](#keyboard-shortcuts)
6. [User Interface Components](#user-interface-components)
7. [Configuration System](#configuration-system)
8. [History & Logging](#history--logging)
9. [Notifications](#notifications)
10. [Theme Management](#theme-management)

---

## Authentication & Sign-In

### Supported Authentication Methods

#### 1. **Email Sign-In**
- **Type**: Form-based authentication
- **Required Fields**:
  - Username/Email address
  - Password
  - Organization name
- **Session Management**: JWT token-based
- **Token Storage**: Encrypted in local configuration
- **Auto-Login**: Remembers credentials (optional)

#### 2. **Microsoft Sign-In (SSO)**
- **Type**: OAuth 2.0 / Azure AD
- **Protocol**: MSAL (Microsoft Authentication Library)
- **Scopes**: User profile, email
- **Token Refresh**: Automatic silent refresh
- **Account Selection**: Operating System Account

#### 3. **Google Sign-In (SSO)**
- **Type**: OAuth 2.0 / Google Identity
- **Protocol**: Google Sign-In API
- **Scopes**: Profile, email
- **Token Management**: Automatic refresh
- **Account Selection**: Browser-based

### Connection Management

**WebSocket Connection**:
- **Protocol**: WSS (WebSocket Secure)
- **Purpose**: Real-time server communication
- **Events Handled**:
  - Workflow updates
  - User status changes
  - Server notifications
  - License validation
- **Reconnection**: Automatic with exponential backoff
- **Heartbeat**: Periodic ping/pong for connection health

**Session Limits**:
- Maximum allowed sessions per user
- Concurrent device restrictions
- Session timeout handling
- "Agent-allowed-sessions-limit-reached" error

### Sign-Out Process

**Actions Performed**:
1. Send logout notification to server
2. Clear JWT token
3. Remove cached user object
4. Disconnect WebSocket
5. Clear project cache
6. Reset UI state
7. Terminate SAP/Java bridge processes

---

## Workflow Management

### Workflow Data Structure

```csharp
Workflow {
_id: string         // Unique identifier
  name: string         // Display name
  projectid: string        // Parent project ID
  publishId: string        // Published version ID
  status: string    // "Active" | "Disabled" | "Draft"
  Xaml: string            // Workflow definition
  FilePath: string        // Local file path
  current_version: int    // Version number
  State: string        // Execution state
  Instances: []           // Running instances
  hasRight(user, right)// Permission check
}
```

### Workflow States

| State | Description | Can Execute? |
|-------|-------------|--------------|
| **Loaded** | Workflow loaded, ready to run | ? Yes |
| **Running** | Currently executing | ? No |
| **Idle** | Waiting for input/event | ?? Depends |
| **Completed** | Finished successfully | ? Yes |
| **Failed** | Terminated with error | ? Yes (retry) |
| **Aborted** | Manually stopped | ? Yes (retry) |
| **Terminated** | System terminated | ? Yes (retry) |

### Workflow Versioning

**Version Control**:
- Each workflow has a `current_version` number
- Published workflows have a `publishId`
- Version format: `{Major}.{Minor}.{Build}` (e.g., "2.0.0")
- Versions are retrieved from server on execution

**Version Resolution**:
1. Check `publishId` for published version
2. Query server for latest version
3. Cache locally for performance
4. Validate against current version

### Project Structure

```csharp
Project {
  _id: string          // Unique identifier
  name: string             // Project name
  Path: string    // Local directory
  Workflows: []  // List of workflows
  dependencies: object     // NuGet packages
  _acl: []                // Access control list
  IsExpanded: bool        // UI expansion state
}
```

**Project Organization**:
- Projects contain multiple workflows
- Stored in `%AppData%\RPAAssistant\Projects\`
- Dependencies managed via NuGet
- Project-level permissions

---

## Execution Engine

### Workflow Instance Lifecycle

**1. Creation**:
```csharp
CreateInstance(parameters, queuename, 
      correlationId, onComplete, 
        onIdle, onBookmark, onVisual)
```

**2. Execution**:
- Instance assigned unique `InstanceId`
- State transitions tracked
- Bookmarks for async operations
- Visual tracking (optional)

**3. Monitoring**:
- Real-time status updates
- Execution time tracking (`Stopwatch`)
- Parameter passing
- Error capture

**4. Completion**:
- Final state: Completed/Failed/Aborted
- Trigger completion callbacks
- Log to history database
- Clean up resources

### Execution Parameters

**Input Parameters**:
- Dictionary<string, object> structure
- Strongly-typed arguments
- Parameter validation before execution
- Default values supported

**Parameter Types**:
- `InArgument(x:String)` - Text input
- `InArgument(x:Int32)` - Integer numbers
- `InArgument(x:Double)` - Decimal numbers
- `InArgument(x:Boolean)` - True/False checkboxes
- `InArgument(x:Single)` - Single-precision numbers

**Dynamic Field Generation**:
- Parses workflow XAML for parameters
- Generates UI controls automatically
- Validates input types
- Persists values per workflow

### Error Handling

**Error Capture**:
- Exception details logged
- Stack trace preserved
- User-friendly message extraction
- Severity classification

**Error Display**:
- Failed Workflows section
- Toast notifications (optional)
- Full error message in Jobs history
- Copy-to-clipboard functionality

**Recovery Options**:
- Retry execution
- Clear from failed list
- View detailed logs
- Edit parameters and retry

---

## Reminder System

### Database Schema

**Storage**: SQLite database  
**Location**: `%AppData%\RPAAssistant\{UserID}_{OrgID}.db`

**Table Structure**:
```sql
CREATE TABLE Reminders (
  ReminderId TEXT PRIMARY KEY,
  WorkflowId TEXT,
  WorkflowName TEXT,
  ProjectName TEXT,
  ReminderRecurrence TEXT,
  Every INTEGER,
  TriggerTime TEXT,
  TriggeringDateTime TEXT,
  IsNotified INTEGER
)
```

### Recurrence Logic

**Once (One-Time)**:
- Single execution at specified `TriggeringDateTime`
- `IsNotified = 0` initially
- After execution: `IsNotified = 1`
- Auto-deleted after successful execution

**Daily**:
- `ReminderRecurrence = "Daily"`
- Executes every `Every` days
- Time extracted from `TriggerTime`
- Next run calculated: `LastRun + Every days`

**Weekly**:
- `ReminderRecurrence = "Weekly"`
- Executes on specific days of week
- `Every` represents day flags (e.g., Monday=1, Tuesday=2)
- Time from `TriggerTime`

**Monthly**:
- `ReminderRecurrence = "Monthly"`
- Executes on specific day of month
- `Every` represents day number (1-31)
- Handles month-end variations

### Timer Implementation

**Polling System**:
- Timer checks every 60 seconds
- Compares current time with `TriggeringDateTime`
- Executes when match found
- Updates `IsNotified` flag

**Execution Flow**:
1. Timer tick event fires
2. Query database for due reminders
3. Filter by `IsNotified = 0` and `DateTime <= Now`
4. For each due reminder:
   - Load workflow from cache
   - Create workflow instance
   - Execute with stored parameters
   - Update `IsNotified = 1`
   - Log to history
5. For recurring reminders:
   - Calculate next run time
   - Update `TriggeringDateTime`
   - Reset `IsNotified = 0`

**Edge Cases Handled**:
- System time changes
- Missed executions (computer off)
- Daylight saving time transitions
- Leap year handling for monthly

---

## Keyboard Shortcuts

### Hotkey Registration

**Technology**: Windows Global Hotkeys API  
**Implementation**: `KeyboardHook` class

**Registration Process**:
1. Load shortcuts from database
2. Parse `Modifier` + `Key` combinations
3. Register with Windows via P/Invoke
4. Hook keyboard events globally

**Supported Modifiers**:
- `ModifierKeys.Control` (Ctrl)
- `ModifierKeys.Alt` (Alt)
- `ModifierKeys.Shift` (Shift)
- `ModifierKeys.Windows` (Win)

**Key Mapping**:
- Virtual key codes (VK_*)
- Function keys (F1-F24)
- Alphanumeric keys (A-Z, 0-9)
- Special keys (Insert, Delete, etc.)

### Shortcut Database

**Storage**: `shortcuts.db` SQLite database  
**Location**: `%AppData%\RPAAssistant\`

**Schema**:
```sql
CREATE TABLE Shortcuts (
  ShortcutId TEXT PRIMARY KEY,
  WorkflowId TEXT,
  Modifier INTEGER,
  Key INTEGER
)
```

**Modifier Values** (bit flags):
- Control: 2
- Alt: 1
- Shift: 4
- Windows: 8

### Event Handling

**Hook_KeyPressed Event**:
```csharp
void Hook_KeyPressed(object sender, KeyPressedEventArgs e) {
  // 1. Match modifier + key against stored shortcuts
  // 2. Find associated workflow
  // 3. Verify workflow is available
  // 4. Execute workflow
}
```

**Conflict Resolution**:
- First registered shortcut takes precedence
- Application-specific shortcuts override global
- Windows system shortcuts have highest priority
- User notified of registration failures

---

## User Interface Components

### Main Window Layout

**Structure**:
```
???????????????????????????????????????
?  Title Bar (Custom)         ?
???????????????????????????????????????
?  Search Bar | Refresh | Profile     ?
???????????????????????????????????????
?  Tabs   ?  Content Area    ?
?  ?????  ?  ???????????????????????  ?
?  ? A ?  ?  ? Workflow List ?  ?
?  ? R ?  ?  ? or       ?  ?
?  ? J ?  ?  ? Reminder List     ?  ?
?  ?????  ?  ???????????????????????  ?
?         ?  ???????????????????????  ?
?  ?  ? Configure Panel     ?  ?
?      ?  ???????????????????????  ?
???????????????????????????????????????
?  Status Bar                  ?
???????????????????????????????????????
```

**Tabs**:
- **Automations**: Workflow management
- **Reminders**: Scheduled task management
- **Jobs**: Execution history (per-workflow)

### Workflow Card Layout

**Components**:
- Workflow icon/logo
- Workflow name (primary)
- Project name (secondary)
- Status indicator
- Action buttons (on hover):
  - ?? Play (green)
  - ?? Stop (red, if running)
  - ?? Configure

**Visual States**:
- **Default**: Light background, subtle border
- **Hover**: Action buttons appear
- **Selected**: Highlighted border, configure panel visible
- **Running**: Progress indicator, pulsing animation
- **Failed**: Red accent, error icon

### Dynamic Configure Panel

**Auto-Generated Fields**:

Parses workflow XAML to extract:
```xml
<x:Members>
  <x:Property Name="ParameterName" Type="InArgument(x:String)" />
</x:Members>
```

Generates appropriate control:
- **TextBox** for strings
- **NumericTextBox** for integers/doubles
- **CheckBox** for booleans

**Input Validation**:
- Type checking (Int32, Double, String)
- Required field validation
- Min/max value constraints
- Regex pattern matching

**Value Persistence**:
- Stored in workflow XAML attributes
- Saved to local file on "Save" click
- Loaded automatically on workflow selection

### System Tray Integration

**Tray Icon**:
- Company logo icon
- Tooltip: "RPA Assistant" or custom org name
- Left-click: Restore window
- Right-click: Context menu

**Context Menu**:
- "RPA Assistant" (with logo) - Restore
- Separator
- "Exit" - Quit application

**Notifications**:
- Balloon tooltips for workflow completion
- Icon types: Info (success), Error (failure)
- Auto-dismiss after 5-10 seconds
- Click to restore window

---

## Configuration System

### Configuration File Structure

**Location**: `%AppData%\RPAAssistant\config.json`

**Schema**:
```json
{
  "wsurl": "wss://server.com/ws",
  "organizationName": "MyCompany",
  "username": "user@company.com",
  "password": "encrypted_bytes",
  "jwt": "encrypted_token",
  "userobj": { /* user details */ },
  "access_token": "token",
  "culture": "en",
  "isAssistant": true,
  "isGroupByProjects": false,
  "notify_on_workflow_end": true,
  "notify_on_workflow_remote_end": false,
  "showloadingscreen": true,
  "cancelkey": "ctrl+shift+f12",
  "trackID": "optional_tracking_id",
  "files_pending_deletion": [],
  "log_debug": false,
  "log_warning": true,
  "log_verbose": false,
  "log_selector": false,
  "log_selector_verbose": false,
  "log_network": false,
  "log_activity": false,
  "log_output": true,
  "max_workflows": 1000
}
```

### Configuration Properties

| Property | Type | Default | Description |
|----------|------|---------|-------------|
| `wsurl` | string | "" | WebSocket server URL |
| `organizationName` | string | "" | Organization identifier |
| `username` | string | "" | User login name |
| `password` | byte[] | [] | Encrypted password |
| `jwt` | byte[] | [] | Encrypted JWT token |
| `culture` | string | "en" | UI language code |
| `isGroupByProjects` | bool | false | Project grouping toggle |
| `notify_on_workflow_end` | bool | true | Local workflow notifications |
| `notify_on_workflow_remote_end` | bool | false | Remote workflow notifications |
| `showloadingscreen` | bool | true | Splash screen display |
| `cancelkey` | string | "ctrl+shift+f12" | Emergency stop hotkey |
| `log_*` | bool | varies | Logging level toggles |

### Configuration Access

**Read**:
```csharp
AgentConfig.local.propertyName
```

**Write**:
```csharp
AgentConfig.local.propertyName = value;
AgentConfig.Save();
```

**Reload**:
```csharp
AgentConfig.Reload(); // Re-read from disk
```

### Encryption

**Sensitive Data**:
- Password: AES-256 encryption
- JWT tokens: AES-256 encryption
- Keys stored in Windows Credential Manager (optional)

**Security Features**:
- No plain-text credentials in config
- Token refresh on expiration
- Session timeout handling
- Secure memory cleanup on exit

---

## History & Logging

### Execution History Database

**Storage**: `{UserID}_{OrgID}.db` SQLite database  
**Location**: `%AppData%\RPAAssistant\`

**Schema**:
```sql
CREATE TABLE WorkflowHistory (
  Id INTEGER PRIMARY KEY AUTOINCREMENT,
  WorkflowJson TEXT,
  ExecutionDate DATETIME
)
```

**WorkflowJson Structure**:
```json
{
  "Workflow": {
    "_id": "workflow_id",
 "name": "Workflow Name",
    "projectid": "project_id"
  },
  "ProjectName": "Project Name",
  "State": "Completed | Failed | Aborted",
  "LastRun": "2025-01-15T10:30:00",
  "WfExecutionTime": "00:02:15",
  "Message": "Error details if failed"
}
```

### History Management

**Saving Executions**:
```csharp
void SaveHistory(string workflowJson) {
  // 1. Serialize WorkflowProjectStatus to JSON
  // 2. Insert into database with timestamp
  // 3. Limit to last N executions (configurable)
}
```

**Querying History**:
- **Recent Workflows**: Last 3 unique workflows
- **Jobs History**: All executions for selected workflow
- Ordered by `LastRun` descending
- Grouped by workflow ID to avoid duplicates

**Data Retention**:
- Configurable retention period
- Auto-cleanup of old records
- Export functionality (optional)

### Application Logs

**Log Files**:
- **Location**: `%AppData%\RPAAssistant\Logs\`
- **Format**: `RPA_YYYY-MM-DD.log`
- **Rotation**: Daily, keep last 30 days

**Log Levels**:
- **Debug**: Detailed diagnostic information
- **Information**: General informational messages
- **Warning**: Unexpected but handled conditions
- **Error**: Error conditions requiring attention
- **Critical**: Critical failures

**Log Categories**:
- **Activity**: Workflow activity execution
- **Selector**: UI element selection details
- **Network**: WebSocket and HTTP communication
- **Output**: Console output from workflows

**UI Tracing**:
- **Trace Messages**: Real-time log viewer in UI
- **Output Messages**: Console output panel
- Color-coded by severity
- Filter by category
- Copy to clipboard
- Clear history button

---

## Notifications

### Notification Types

#### 1. **System Tray Balloons**
- **Success Notifications**:
  - Title: Workflow name
  - Message: "Completed in HH:MM:SS"
  - Icon: Info (i)
  - Duration: 5 seconds
- **Error Notifications**:
  - Title: Workflow name
  - Message: Error details
  - Icon: Error (X)
  - Duration: 10 seconds

#### 2. **In-App Toast Notifications**
- Progress updates during execution
- Configuration save confirmations
- Connection status changes
- Reminder trigger notifications

### Notification Configuration

**User Preferences**:
```json
{
  "notify_on_workflow_end": true,      // Local executions
  "notify_on_workflow_remote_end": false  // Remote/scheduled
}
```

**Notification Scenarios**:
| Scenario | Condition | Notification Type |
|----------|-----------|-------------------|
| Local run completes | `notify_on_workflow_end = true` | Balloon |
| Remote run completes | `notify_on_workflow_remote_end = true` | Balloon |
| Reminder triggers | Always | In-app toast |
| Connection lost | Always | Status bar |
| Error occurs | Always | Balloon + Failed section |

**Click Behavior**:
- Clicking balloon restores window
- Window brought to foreground
- Focus set to relevant tab (Jobs/Failed)

---

## Theme Management

### Available Themes

1. **Blue Theme** (Default)
   - Primary: `#0078D4` (Microsoft Blue)
   - Accent: `#005A9E`
   - Background: `#FFFFFF`
   - Text: `#000000`

2. **Light Theme**
   - Primary: `#EDEDED`
   - Accent: `#CCCCCC`
   - Background: `#FFFFFF`
   - Text: `#333333`

3. **Dark Theme**
   - Primary: `#2D2D30`
   - Accent: `#3E3E42`
   - Background: `#1E1E1E`
   - Text: `#CCCCCC`

### Theme Implementation

**Resource Dictionaries**:
- Located in `Themes/` folder
- Separate XAML file per theme
- Merged at runtime

**Theme Structure**:
```xaml
<ResourceDictionary>
  <Color x:Key="PrimaryColor">#0078D4</Color>
  <SolidColorBrush x:Key="PrimaryBrush" Color="{StaticResource PrimaryColor}"/>
  <!-- More colors and brushes -->
</ResourceDictionary>
```

**Theme Application**:
```csharp
ThemeManager.Instance.LoadSavedTheme();    // On startup
ThemeManager.Instance.ApplyTheme("Blue");  // User selection
```

**Persistence**:
- Current theme stored in `AgentConfig.local.theme`
- Applied automatically on next launch
- No restart required for theme change

---

## Advanced Features

### DPI Scaling Support

**Dynamic Height Adjustment**:
```csharp
double GetSystemScaleFactor() {
  // Returns: 1.0, 1.25, 1.5, 1.75, 2.0
}

void AdjustWindowHeight(double dpiScaling) {
  // Calculates optimal window height based on DPI
  // Adjusts list heights for different resolutions
}
```

**Scaling Factors**:
- 100% DPI ? 85% screen height
- 125% DPI ? 90% screen height
- 150% DPI ? 92% screen height
- 175% DPI ? 94% screen height
- 200% DPI ? 96% screen height

### Single Instance Management

**Implementation**:
- Mutex-based single instance check
- Command-line argument passing to existing instance
- Focus restoration if already running

**Behavior**:
- First launch: Create new instance
- Second launch: Pass args to first instance, exit
- Instance brought to foreground automatically

### Dependency Management

**NuGet Package Installation**:
```csharp
async Task InstallDependencies(Project project, bool force) {
  // 1. Parse project.dependencies (JSON)
  // 2. Check if package already installed
  // 3. Download and extract NuGet package
  // 4. Copy to extensions directory
  // 5. Load assembly dynamically
}
```

**Extension Directory**:
- Location: `%AppData%\RPAAssistant\Projects\extensions\`
- Contains workflow dependencies (DLLs)
- Auto-loaded on workflow execution

---

## Performance Optimization

### Caching Strategy

**Workflow Cache**:
- Local copy of workflow XAML
- Reduces server round-trips
- Invalidated on version change

**Project Cache**:
- Local copy of project structure
- Refreshed on manual reload only
- Persisted between sessions

**User Data Cache**:
- JWT token cached for 24 hours
- User profile cached locally
- Organization details cached

### Memory Management

**Observable Collections**:
- Used for UI binding performance
- Auto-updates on data changes
- Efficient add/remove operations

**Workflow Instance Cleanup**:
- Completed instances disposed after 60 seconds
- Failed instances retained until cleared
- Memory released after disposal

### UI Responsiveness

**Async Operations**:
- All server calls async/await
- UI never blocks on long operations
- Progress indicators for long tasks

**Background Threads**:
- Workflow execution on worker threads
- Database operations on background thread
- UI updates via `SynchronizationContext`

---

## Security Considerations

### Authentication Security

- Passwords never stored in plain text
- JWT tokens encrypted at rest
- Token refresh automatic before expiry
- Session validation on every server request

### Network Security

- WebSocket over TLS (WSS)
- Certificate validation enforced
- Man-in-the-middle protection
- Network traffic encrypted

### Local Data Security

- Configuration file encrypted
- Database files not accessible by other users
- Windows user profile isolation
- No sensitive data in logs

---

**End of Feature Reference**

*This document provides technical details for advanced users and system administrators. For standard user instructions, refer to the User Guide.*
