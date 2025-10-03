# MAlockin Plugin Status Display Feature

## Overview
This feature adds a visual status indicator for the MAlockin plugin using grandMA3's fixture and DMX remote system. When the plugin loads, it automatically creates a dimmer fixture and configures DMX remotes to display the plugin's running status.

## Implementation

### 1. Create_Status_Fixture()
Creates a dimmer fixture in the patch to serve as a status indicator:
- **Fixture ID**: 9999
- **Name**: MAlockin_Status
- **DMX Address**: 1.512
- **Initial Value**: 100% (fully on to indicate plugin is running)

### 2. Configure_Status_Remote()
Sets up a DMX Remote input to control the status fixture:
- **Remote ID**: 1.1
- **Name**: MAlockin_Status_Input
- **DMX Address**: 1.511
- **Target**: Linked to Fixture 9999

### 3. Display_Plugin_Status()
Main orchestration function that:
- Displays console messages indicating plugin status
- Calls Create_Status_Fixture() to set up the indicator fixture
- Calls Configure_Status_Remote() to configure the DMX remote
- Provides success/failure feedback via console

## Usage

The status display is automatically initialized when the plugin loads. You will see:

1. **Console Messages**:
   ```
   ===================================
   MAlockin Plugin Status: RUNNING
   ===================================
   Creating MAlockin status indicator fixture...
   MAlockin status indicator fixture created at Fixture 9999
   Configuring DMX Remote for MAlockin status...
   DMX Remote configured for MAlockin status at Remote 1.1
   Plugin status display initialized successfully
   ```

2. **Visual Indicator**: Fixture 9999 will be set to 100% brightness in the patch

3. **DMX Remote**: Remote 1.1 will be configured and linked to the status fixture

## Technical Details

### Integration Point
The `Display_Plugin_Status()` function is called in the `Main()` function during plugin initialization, right after the OS detection:

```lua
What_OS()                   -- OS detection
Display_Plugin_Status()     -- Status display initialization
```

### GrandMA3 Commands Used
- `Store Fixture 9999` - Creates/stores the fixture
- `Assign Fixture 9999 /name='...'` - Names the fixture
- `Assign Fixture 9999 At DMX 1.512` - Assigns DMX address
- `Fixture 9999 At 100` - Sets fixture intensity to 100%
- `Store Remote 1.1` - Creates/stores the remote input
- `Assign Remote 1.1 /name='...'` - Names the remote
- `Assign Remote 1.1 /DMXAddress='...'` - Sets DMX address for remote
- `Assign Remote 1.1 /Target='...'` - Links remote to fixture

## Benefits

1. **Visual Confirmation**: Users can immediately see that the plugin is running
2. **Console Output**: Detailed logging for troubleshooting
3. **Remote Control**: The DMX remote allows external systems to monitor the plugin status
4. **Automatic Setup**: No manual configuration required

## Notes

- The fixture ID 9999 was chosen to avoid conflicts with typical user fixtures
- The DMX addresses (1.511 and 1.512) are at the end of the first universe
- The status indicator remains active while the plugin is running
- If the plugin is uninstalled, the fixture and remote should be manually removed if no longer needed
