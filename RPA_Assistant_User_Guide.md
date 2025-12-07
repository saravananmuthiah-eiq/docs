# RPA Assistant User Guide

**Version 6.5**  
**Last Updated:** January 2025

---

## Table of Contents

1. [Introduction](#introduction)
2. [Getting Started](#getting-started)
3. [User Interface Overview](#user-interface-overview)
4. [Core Features](#core-features)
5. [Running Automations](#running-automations)
6. [Managing Workflows](#managing-workflows)
7. [Reminders](#reminders)
8. [Preferences & Settings](#preferences--settings)
9. [Keyboard Shortcuts](#keyboard-shortcuts)
10. [Troubleshooting](#troubleshooting)
11. [FAQs](#faqs)

---

## Introduction

### What is RPA Assistant?

RPA Assistant is a lightweight desktop application that allows you to run, monitor, and manage your automation workflows directly from your system tray. It provides quick access to your automations without opening the full RPA Bot Studio application.

### Key Benefits

- **Quick Access**: Run automations instantly from a compact interface
- **System Tray Integration**: Runs quietly in the background without cluttering your desktop
- **Keyboard Shortcuts**: Execute workflows using custom hotkeys
- **Smart Reminders**: Schedule workflows to run automatically at specific times
- **Job History**: Track execution history and review past runs
- **Lightweight**: Minimal system resources compared to the full studio

---

## Getting Started

### Installation

1. Download and run the **RPA Assistant Installer** from your organization's portal
2. Follow the installation wizard prompts
3. The application will automatically start after installation

### First-Time Sign In

When you launch RPA Assistant for the first time:

1. The **Sign In** window will appear
2. Choose your authentication method:
   - **Email Sign In**: Enter your organization credentials
   - **Microsoft Sign In**: Use your Microsoft account
   - **Google Sign In**: Use your Google account
3. Enter your **Organization Name** (provided by your administrator)
4. Click **Sign In**

> **Note**: The Assistant will connect to the server configured by your administrator. Contact your IT department if you encounter connection issues.

### Auto-Start with Windows

You can configure RPA Assistant to launch automatically when Windows starts:

1. Open **Preferences** from the user menu
2. Toggle **Auto Start with Windows** to ON
3. The application will now start automatically on system boot

---

## User Interface Overview

### Main Window

The RPA Assistant window is divided into four main sections:

#### 1. **Header Section**
- **Search Bar**: Quickly find workflows by name
- **Refresh Button**: Reload workflows from the server
- **User Profile Icon**: Access account settings and preferences

#### 2. **Automations Tab**
Displays all available workflows grouped by:
- **All Automations**: Complete list of workflows you can run
- **Recent Workflows**: Your three most recently executed automations
- **Running Workflows**: Currently executing automations
- **Failed Workflows**: Workflows that encountered errors

#### 3. **Reminders Tab**
Manage scheduled automation tasks and recurring workflows.

#### 4. **Jobs Tab**
View detailed execution history for individual workflows including:
- Execution time and date
- Success/failure status
- Error messages (if applicable)

### System Tray Icon

When minimized, RPA Assistant appears in the Windows system tray:

- **Single Click**: Opens the Assistant window
- **Right Click**: Shows context menu with:
  - Open RPA Assistant
  - Exit

---

## Core Features

### 1. Search Workflows

**Purpose**: Quickly find specific automations in large workflow collections.

**How to Use**:
1. Click on the **search box** at the top of the Automations tab
2. Start typing the workflow name
3. The list will automatically filter to show matching workflows
4. Clear the search to view all workflows again

> **Tip**: Search is case-insensitive and searches anywhere in the workflow name.

---

### 2. Group by Projects

**Purpose**: Organize workflows by their parent projects for better navigation.

**How to Enable**:
1. Open **Preferences**
2. Toggle **Group by Projects** to ON
3. Workflows will now be organized under project folders

**View Options**:
- **Group by Projects View**: Workflows organized under project names
- **List View**: Flat list of all workflows

> **Tip**: Use project grouping when working with multiple projects containing many workflows.

---

### 3. View Recent Workflows

**Purpose**: Quick access to your most frequently used automations.

**Features**:
- Displays the **three most recently run** workflows
- Shows last execution date and time
- Auto-updates after each workflow execution
- Formatted time display:
  - "Today - 10:30 AM" for same-day executions
  - "Yesterday - 3:45 PM" for previous day
  - "12/15/2024 - 2:15 PM" for older executions

**Access**:
- Located in the **Recent Workflows** section at the top of the Automations tab

---

### 4. Monitor Running Workflows

**Purpose**: Track actively executing automations in real-time.

**What You'll See**:
- Workflow name and project
- Current status
- Progress indicator (if available)
- **Stop** button to abort execution

**How to Stop a Running Workflow**:
1. Locate the workflow in the **Running Workflows** section
2. Click the **Stop** button (red square icon)
3. Confirm the action when prompted
4. The workflow will terminate gracefully

---

### 5. View Failed Workflows

**Purpose**: Review and troubleshoot workflows that encountered errors.

**Information Displayed**:
- Workflow name
- Error message
- Timestamp of failure
- Execution duration

**Actions Available**:
- **Clear**: Remove the workflow from the failed list
- **Retry**: Run the workflow again
- **View Details**: See complete error log

> **Troubleshooting Tip**: Check the error message for specific details. Common issues include missing files, network connectivity, or permission errors.

---

## Running Automations

### Method 1: Using the Play Button

1. Navigate to the **Automations** tab
2. Locate your desired workflow
3. Hover over the workflow card
4. Click the **Play** button (green triangle icon)
5. The workflow will begin executing

> **Note**: The workflow must be in "Active" status to run. Contact your administrator if a workflow is disabled.

### Method 2: Using Keyboard Shortcuts

1. Assign a keyboard shortcut to a workflow (see [Keyboard Shortcuts](#keyboard-shortcuts))
2. Press the configured key combination from anywhere in Windows
3. The workflow will execute immediately

### Method 3: Using Reminders

1. Create a reminder for the workflow (see [Reminders](#reminders))
2. The workflow will run automatically at the scheduled time

### Execution Indicators

**During Execution**:
- Workflow appears in **Running Workflows** section
- Status shows as "Running"
- Progress may display for supported workflows

**After Completion**:
- **Success**: Workflow moves to Jobs history
- **Failure**: Appears in Failed Workflows section
- **Notification**: System tray balloon notification (if enabled in preferences)

---

## Managing Workflows

### Configure Workflow Parameters

Some workflows require input values before execution. To configure parameters:

1. Select a workflow from the list
2. The **Configure** tab appears on the right side
3. View and modify available parameters:
   - **Text Fields**: Enter string values
   - **Number Fields**: Enter numeric values (integers or decimals)
   - **Checkboxes**: Toggle boolean options
4. Click **Save** to store your configuration
5. Click **Run** to execute with the configured values

**Parameter Types**:
- **Input Arguments**: Values you provide before execution
- **Variables**: Internal workflow values (displayed but not editable)

> **Important**: Parameter values are saved per workflow and persist across sessions.

### Clear Configuration

To reset all workflow parameters to their default values:

1. Open the workflow's **Configure** tab
2. Click **Clear**
3. Confirm the action
4. All fields will be reset to empty/default values

---

## Reminders

### What are Reminders?

Reminders allow you to schedule workflows to run automatically at specific times or on a recurring basis. This is ideal for:
- Daily reports
- Scheduled data processing
- Regular system maintenance tasks
- Periodic notifications

### Create a New Reminder

1. Navigate to the **Reminders** tab
2. Click **Add Reminder** or **+ New**
3. Fill in the reminder details:
   - **Workflow Name**: Select from dropdown
   - **Recurrence**: Choose frequency
     - Once
     - Daily
     - Weekly
 - Monthly
   - **Trigger Date & Time**: Set when to run
   - **Every**: For recurring reminders (e.g., every 2 days)
4. Click **Save**

### Recurrence Options

**Once (One-Time)**:
- Runs at a specific date and time
- Automatically deleted after execution

**Daily**:
- Runs every day at the specified time
- Optionally skip weekends

**Weekly**:
- Runs on selected days of the week
- Choose specific weekdays

**Monthly**:
- Runs on a specific day each month
- Choose date (1st, 15th, last day, etc.)

### Edit Existing Reminders

1. Go to the **Reminders** tab
2. Click on the reminder you want to modify
3. Update the fields in the **Edit** section
4. Click **Update** to save changes

### Delete Reminders

1. Locate the reminder in the list
2. Click the **Delete** button (trash icon)
3. Confirm deletion when prompted

> **Note**: Deleted reminders cannot be recovered. The workflow will no longer run automatically.

### Reminder Notifications

When a reminder triggers:
- The workflow executes automatically
- A system notification appears (if enabled)
- Execution is logged in Jobs history
- You can monitor progress in Running Workflows

### Search Reminders

Use the search bar in the Reminders tab to:
- Filter by workflow name
- Find reminders by project
- Quickly locate specific schedules

---

## Preferences & Settings

Access Preferences by clicking your **user profile icon** > **Preferences**.

### General Settings

#### **Auto Start with Windows**
- **Description**: Launch RPA Assistant automatically when Windows starts
- **Default**: OFF
- **When to Enable**: If you use reminders or want instant access to workflows

#### **Group by Projects**
- **Description**: Organize workflows under project folders
- **Default**: OFF
- **When to Enable**: When working with multiple projects

#### **Notifications**
- **Description**: Show system tray notifications for workflow completion
- **Options**:
  - Notify on workflow end (local runs)
  - Notify on remote workflow end
- **Default**: ON

### Server Settings

Configure connection to your RPA platform server:

- **Server URL**: Your organization's RPA server address
- **Organization Name**: Your organization identifier
- **WebSocket URL**: Real-time communication endpoint

> **Warning**: Changing server settings requires re-authentication. You'll be signed out and need to log in again.

### Theme Selection

Choose your preferred color theme:
- **Blue** (Default)
- **Light**
- **Dark**

**To Change Theme**:
1. Open Preferences
2. Select your preferred theme from the dropdown
3. Click **Apply**
4. The interface updates immediately

### Language / Localization

Change the application language:

1. Open Preferences
2. Select **Language** from the dropdown
3. Choose your preferred language:
   - English
   - Spanish (Español)
   - French (Français)
   - German (Deutsch)
   - Portuguese (Português)
   - Chinese (??)
   - And more...
4. Click **Apply**
5. Restart the application for changes to take effect

---

## Keyboard Shortcuts

### Assign Shortcuts to Workflows

Make your workflows accessible via global keyboard shortcuts:

1. Select a workflow from the Automations list
2. Click in the **Key Shortcut** field (Configure tab)
3. Press your desired key combination:
   - Example: `Ctrl + Alt + R`
   - Example: `Ctrl + Shift + F1`
4. Click **Save**
5. The shortcut is now active globally

**Supported Modifiers**:
- **Ctrl**: Control key
- **Alt**: Alt key
- **Shift**: Shift key
- **Win**: Windows key

**Supported Keys**:
- Function keys (F1-F12)
- Letter keys (A-Z)
- Number keys (0-9)
- Special keys (Insert, Delete, Home, End, etc.)

> **Tip**: Use Ctrl + Alt + [Letter] combinations for easy-to-remember shortcuts.

### Best Practices for Shortcuts

? **DO**:
- Use 3-key combinations (e.g., Ctrl + Alt + F1)
- Assign shortcuts to frequently used workflows
- Document your shortcuts for reference

? **DON'T**:
- Avoid single-key or 2-key shortcuts (may conflict with other applications)
- Don't reuse system shortcuts (Ctrl + C, Ctrl + V, etc.)
- Avoid shortcuts already used by other applications

### Remove Shortcuts

1. Select the workflow with an assigned shortcut
2. Click in the **Key Shortcut** field
3. Clear the field manually or press **Delete**
4. Click **Save**

---

## Troubleshooting

### Common Issues and Solutions

#### **1. Cannot Connect to Server**

**Symptoms**: 
- Sign-in window shows "Connection failed"
- Workflows don't load after sign-in

**Solutions**:
1. Check your internet connection
2. Verify the server URL in Preferences
3. Confirm your organization name is correct
4. Contact your administrator to verify server status
5. Check firewall/proxy settings

---

#### **2. Workflow Fails to Run**

**Symptoms**:
- Workflow appears in Failed Workflows
- Error message displayed

**Solutions**:
1. **Check Error Message**: Review the specific error in Failed Workflows section
2. **Verify Permissions**: Ensure you have "invoke" rights for the workflow
3. **Check Status**: Workflow must be "Active" (not Disabled or Draft)
4. **Review Parameters**: Verify required input values are configured correctly
5. **Check Dependencies**: Ensure all required packages and files are available

**Common Error Messages**:
- **"Access Denied"**: Contact administrator for workflow permissions
- **"File Not Found"**: Required file or resource is missing
- **"Timeout"**: Workflow exceeded maximum execution time
- **"Invalid Parameter"**: Check configured input values

---

#### **3. Keyboard Shortcut Not Working**

**Symptoms**:
- Pressing shortcut doesn't execute workflow
- No response when using assigned keys

**Solutions**:
1. Verify the shortcut is saved (check Configure tab)
2. Ensure RPA Assistant is running (check system tray)
3. Check for conflicts with other applications
4. Try reassigning a different key combination
5. Restart RPA Assistant

---

#### **4. Reminders Not Triggering**

**Symptoms**:
- Workflow doesn't run at scheduled time
- No notification received

**Solutions**:
1. Verify RPA Assistant is running at the scheduled time
2. Check reminder settings (date, time, recurrence)
3. Ensure system clock is accurate
4. Verify workflow is Active and not disabled
5. Check notification settings in Preferences

---

#### **5. Workflows Not Appearing**

**Symptoms**:
- Automations list is empty
- Missing workflows that should be available

**Solutions**:
1. Click the **Refresh** button to reload from server
2. Verify you're signed in with the correct account
3. Check search filter (clear search box)
4. Verify you have access permissions to the workflows
5. Contact administrator to confirm workflow assignments

---

#### **6. Application Won't Start**

**Symptoms**:
- Double-clicking icon does nothing
- Application crashes immediately

**Solutions**:
1. Check if application is already running (system tray)
2. Restart your computer
3. Reinstall RPA Assistant
4. Check Windows Event Viewer for error logs
5. Ensure .NET Framework 4.8 or higher is installed

---

### Getting Help

If you continue experiencing issues:

1. **Check Documentation**: Visit the online help portal at your organization's URL
2. **Contact Support**: Reach out to your RPA administrator or IT helpdesk
3. **View Logs**: Provide error logs from `%AppData%\RPAAssistant\Logs` when reporting issues
4. **Report Bugs**: Use your organization's ticketing system

---

## FAQs

### General Questions

**Q: What's the difference between RPA Assistant and RPA Bot Studio?**  
**A**: RPA Assistant is a lightweight runtime application for executing workflows, while RPA Bot Studio is the full development environment for creating and editing workflows. Think of Assistant as a "player" and Studio as an "editor."

**Q: Can I create or edit workflows in RPA Assistant?**  
**A**: No. RPA Assistant is designed only for running and monitoring workflows. Use RPA Bot Studio to create or modify automations.

**Q: How many workflows can I run at once?**  
**A**: You can run multiple workflows simultaneously. The exact limit depends on your system resources and license type. Contact your administrator for specific limits.

**Q: Will RPA Assistant work offline?**  
**A**: RPA Assistant requires an initial connection to load workflows but can run locally cached workflows if disconnected. However, features like refresh and sync require an active connection.

---

### Reminders & Scheduling

**Q: What happens if my computer is off when a reminder triggers?**  
**A**: The reminder will not execute. RPA Assistant must be running for scheduled tasks to work. Consider keeping your computer on or using the cloud-based RPA Robot for 24/7 scheduled tasks.

**Q: Can I run the same workflow multiple times with different reminders?**  
**A**: Yes! You can create multiple reminders for the same workflow with different schedules or parameters.

**Q: How far in advance can I schedule a reminder?**  
**A**: There's no limit. You can schedule reminders days, weeks, or months in advance.

---

### Keyboard Shortcuts

**Q: Can I use the same shortcut for multiple workflows?**  
**A**: No. Each keyboard shortcut must be unique. Assigning a shortcut that's already in use will reassign it to the new workflow.

**Q: Do shortcuts work when RPA Assistant is minimized?**  
**A**: Yes! Shortcuts are global and work as long as RPA Assistant is running, even when minimized to the system tray.

**Q: What happens if my shortcut conflicts with another application?**  
**A**: The behavior depends on focus. The application with focus typically processes the shortcut first. Choose unique combinations to avoid conflicts.

---

### Workflow Execution

**Q: Can I pause a running workflow?**  
**A**: No, workflows cannot be paused. You can only stop (abort) them. To resume, you'll need to restart the workflow.

**Q: Where can I see detailed execution logs?**  
**A**: Execution details and logs are stored in the Jobs history for each workflow. Click on a completed job to view execution time, parameters, and error details.

**Q: What does "Active" vs "Disabled" status mean?**  
**A**: 
- **Active**: Workflow is ready to run
- **Disabled**: Workflow has been deactivated by an administrator and cannot be executed

**Q: Can I run workflows that require manual input?**  
**A**: Yes, if the workflow is designed with attended automation. Interactive prompts will appear during execution.

---

### Configuration & Settings

**Q: Where are my settings stored?**  
**A**: Settings are stored locally in `%AppData%\RPAAssistant\config.json`. This includes server URLs, preferences, and cached workflow information.

**Q: Will my keyboard shortcuts and reminders sync across computers?**  
**A**: No. Shortcuts and reminders are stored locally and do not sync. You'll need to reconfigure them on each computer.

**Q: How do I reset RPA Assistant to default settings?**  
**A**: 
1. Close RPA Assistant completely
2. Navigate to `%AppData%\RPAAssistant`
3. Delete `config.json`
4. Restart the application
5. Sign in again to reconfigure

---

### Security & Permissions

**Q: Who can see my workflow execution history?**  
**A**: Your execution history is visible to you and administrators with appropriate permissions on the RPA server.

**Q: Can I share my keyboard shortcuts with colleagues?**  
**A**: Shortcuts are user-specific and stored locally. Each user must configure their own shortcuts.

**Q: How is my password stored?**  
**A**: Credentials are encrypted using industry-standard encryption and stored securely in the local configuration file.

---

## Tips & Best Practices

### Productivity Tips

1. **Use Descriptive Names**: Rename workflows to clearly describe their function
2. **Organize with Projects**: Use project grouping for better workflow organization
3. **Set Up Favorites**: Assign keyboard shortcuts to your 5 most-used workflows
4. **Regular Cleanup**: Clear old failed workflows and completed jobs periodically
5. **Monitor Regularly**: Check Running Workflows during execution for real-time status

### Performance Tips

1. **Limit Concurrent Runs**: Avoid running too many workflows simultaneously
2. **Close Unnecessary Applications**: Free up system resources during execution
3. **Keep Windows Updated**: Ensure your OS and .NET Framework are current
4. **Regular Restarts**: Restart RPA Assistant weekly to maintain performance
5. **Check Resource Usage**: Monitor CPU/memory if workflows run slowly

### Security Tips

1. **Sign Out When Done**: Always sign out on shared computers
2. **Use Strong Passwords**: Follow your organization's password policy
3. **Keep Software Updated**: Install RPA Assistant updates promptly
4. **Verify Workflows**: Review workflow details before executing on sensitive systems
5. **Report Suspicious Activity**: Contact your administrator if something seems wrong

---

## Glossary

**Workflow**: An automated sequence of tasks/activities that performs a specific business process

**Project**: A collection of related workflows, typically representing a business application or process area

**Job**: A single execution instance of a workflow, including its history and results

**Reminder**: A scheduled trigger that automatically executes a workflow at a specified time

**System Tray**: The area in the Windows taskbar (usually bottom-right) showing background applications

**Hotkey/Shortcut**: A keyboard combination that triggers a specific workflow execution

**Parameter**: An input value or configuration setting required by a workflow

**Active Status**: Indicates a workflow is enabled and available for execution

**Execution History**: Record of all past workflow runs, including timestamps and results

**Failed Workflow**: A workflow that encountered an error and did not complete successfully

---

## Appendix

### System Requirements

**Minimum Requirements**:
- **Operating System**: Windows 10 or later (64-bit)
- **Processor**: Dual-core 2.0 GHz or faster
- **Memory**: 4 GB RAM
- **Storage**: 500 MB available space
- **.NET Framework**: Version 4.8 or later
- **Network**: Internet connection for initial setup and synchronization

**Recommended Requirements**:
- **Operating System**: Windows 11 (64-bit)
- **Processor**: Quad-core 2.5 GHz or faster
- **Memory**: 8 GB RAM or more
- **Storage**: 2 GB available space (SSD recommended)
- **.NET Framework**: Latest version
- **Network**: Broadband internet connection

### File Locations

**Application Files**:
- Installation Directory: `C:\Program Files\RPAAssistant\`
- Executable: `RPAAssistant.exe`

**User Data**:
- Configuration: `%AppData%\RPAAssistant\config.json`
- Workflow Cache: `%AppData%\RPAAssistant\Projects\`
- Logs: `%AppData%\RPAAssistant\Logs\`
- Database: `%AppData%\RPAAssistant\{UserID}_{OrgID}.db`

### Version History

**Version 6.5 (Current)**:
- Enhanced UI with modern design
- Added theme customization
- Improved reminder functionality
- Dynamic workflow parameter configuration
- Performance optimizations

**Version 6.0**:
- Initial release of RPA Assistant
- Core workflow execution features
- Basic reminder system
- System tray integration

---

## Contact & Support

For additional assistance:

**Technical Support**: Contact your organization's IT helpdesk  
**Product Documentation**: Visit your company's internal RPA portal  
**Training Resources**: Refer to your organization's training materials  
**Administrator Contact**: Reach out to your RPA platform administrator

---

**End of User Guide**

*This document is designed for end users of RPA Assistant. For developer documentation or advanced configuration, please refer to the RPA Bot Studio Developer Guide.*

---

© 2025 Your Organization. All rights reserved.
