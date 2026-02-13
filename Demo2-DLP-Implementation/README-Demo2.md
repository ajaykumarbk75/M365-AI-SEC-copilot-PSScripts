# DEMO 2: Microsoft Purview Data Loss Prevention (DLP) Implementation

## Overview
This demo demonstrates how to implement Microsoft Purview Data Loss Prevention (DLP) to protect sensitive organizational data across Microsoft 365 services.

## Learning Objectives
- Create DLP policies for various data types
- Protect sensitive information (credit cards, SSN, etc.)
- Configure DLP across Microsoft 365 services
- Implement user notifications and overrides
- Deploy Endpoint DLP for managed devices

## What You'll Learn
1. **DLP Policy Basics**: Protect sensitive data across email, Teams, SharePoint, and OneDrive
2. **Sensitive Information Types**: Detect credit cards, PII, confidential data
3. **Policy Rules & Actions**: Block, notify, restrict access based on data classification
4. **Endpoint Protection**: Extend DLP to managed Windows and macOS devices
5. **Monitoring & Reporting**: Track policy violations and user actions

## Prerequisites
- Global Administrator or DLP Administrator role
- Microsoft 365 subscription with Microsoft Purview
- Power Admin or Security & Compliance Admin role
- Exchange Online, SharePoint Online, Teams subscriptions

## Installation & Setup

### Step 1: Install Security & Compliance Module
```powershell
Install-Module ExchangeOnlineManagement -Force -AllowClobber
Install-Module Microsoft.Graph.Security -Force -AllowClobber
```

### Step 2: Connect to Security & Compliance Center
```powershell
Import-Module ExchangeOnlineManagement
Connect-IPPSSession  # Security & Compliance endpoint
```

### Step 3: Run the Demo Script
```powershell
.\DLP-Policy-Setup.ps1
```

## Demo Scenarios Covered

### Scenario 1: Protect Credit Card Numbers
- **Data Type**: Credit card numbers, bank routing numbers
- **Action**: Block sharing via email and Teams
- **Users Notified**: Yes
- **Admin Alerts**: Yes
- **Expected Result**: Prevent accidental credit card exposure

### Scenario 2: Protect Personally Identifiable Information
- **Data Types**: SSN, passport numbers, driver's license
- **Action**: Report-only (detect but don't block)
- **User Notification**: Yes with explanation
- **Locations**: Exchange, OneDrive
- **Expected Result**: Identify PII exposure patterns

### Scenario 3: Protect Confidential Business Data
- **Trigger**: Documents labeled "Confidential"
- **Action**: Restrict to internal-only sharing
- **Scope**: SharePoint, OneDrive
- **Expected Result**: Prevent external exposure of critical business documents

### Scenario 4: Teams-Specific DLP
- **Focus**: Teams channels and messages
- **Protection**: Blocks sensitive data in real-time
- **User Experience**: In-context notification with explanation
- **Expected Result**: Secure collaboration in Teams

### Scenario 5: Endpoint DLP
- **Coverage**: Managed Windows and macOS devices
- **Monitored Actions**: Copy to USB, print, cloud uploads
- **Admin Alerts**: Yes with device context
- **Expected Result**: Data protection extends beyond cloud

## Validation Steps

1. **List All DLP Policies**:
```powershell
Get-DlpPolicy | Select-Object Name, Enabled, Mode
```

2. **Review Policy Details**:
```powershell
Get-DlpPolicy -Identity "DLP-CreditCard-Protection" | Format-List
```

3. **Test Policy (Non-Production)**:
   - Create test email with mock credit card number: "4111-1111-1111-1111"
   - Attempt to send via Outlook
   - Verify notification/block occurs

4. **Monitor DLP Reports**:
   - Navigate to Microsoft Purview Compliance Portal
   - Go to Data Loss Prevention > Reports
   - Review policy hits and violations

5. **Check Device Compliance**:
   - Endpoint DLP client status in Microsoft Intune
   - Verify agent installed on managed devices

## Expected Outcomes

✅ Three DLP policies created and configured  
✅ Sensitive information types protected  
✅ User notifications configured  
✅ Endpoint DLP enabled for managed devices  
✅ Policy templates exported for reference  
✅ Admin alerts configured  

## Key Metrics to Monitor

| Metric | Description |
|--------|-------------|
| Policy Violations | Number of DLP rule matches daily |
| User Overrides | % of users overriding DLP blocks |
| False Positives | Legitimate content blocked |
| Email/Teams Blocked | Count of blocked communications |
| Endpoint Events | Device-level DLP violations |

## Protected Data Types

### Financial Data
- Credit card numbers
- Bank routing numbers
- SWIFT codes
- Account numbers

### Personal Information
- Social Security Numbers
- Passport numbers
- Driver's license numbers
- Date of birth

### Business Confidential
- Custom keywords (CONFIDENTIAL, RESTRICTED)
- Sensitivity labels
- Document classifications
- Business critical data

## DLP Policy Best Practices

1. ✓ Start all policies in report-only mode
2. ✓ Monitor for false positives (1-2 weeks)
3. ✓ Gradually move to enforcement
4. ✓ Allow user overrides with justification
5. ✓ Set expiration on user overrides
6. ✓ Configure email alerts for admin review
7. ✓ Exclude service accounts from rules
8. ✓ Review and tune detection rules regularly

## Troubleshooting

### Issue: "DLP Policy not blocking expected content"
**Solution**: 
- Verify policy is enabled (not in report-only)
- Check rule conditions are correct
- Ensure sensitive info type is properly matched
- Review policy rule order (first match wins)

### Issue: "Too many false positives blocking legitimate data"
**Solution**:
- Increase confidence threshold for SIT matching
- Add exceptions for specific users/groups
- Use keyword+SIT combinations for higher specificity
- Adjust policy rules to be less aggressive

### Issue: "Endpoint DLP agent not installing"
**Solution**:
- Verify device is enrolled in Microsoft Intune
- Check device is running supported OS
- Review Intune deployment policy
- Check device compliance status

## Advanced Configurations

### Custom Sensitive Information Types
Create custom SIT for organization-specific data:
```powershell
New-DlpSensitiveInformationType -Name "Contoso ID" -Pattern "CC\d{6}"
```

### Exception Rules
Exclude specific users or groups from DLP enforcement:
```powershell
Set-DlpPolicy -Identity "PolicyName" -ExceptIfFrom "service@contoso.com"
```

### DLP Analytics
Review comprehensive DLP insights:
- Compliance portal > Data Loss Prevention > Analytics
- Visualize policy coverage by location
- Identify at-risk departments
- Track remediation efforts

## Next Steps

1. Test each policy in report-only mode for 2 weeks
2. Monitor policy violations in Compliance Portal
3. Gather feedback from users and departments
4. Adjust detection rules based on false positive rate
5. Move policies to enforcement mode
6. Implement Endpoint DLP on managed devices
7. Regularly review and update SIT definitions
8. Integrate with Microsoft 365 audit logs for forensics

## Related Training Modules
- Module 5: Implement Microsoft Purview Data Loss Prevention
- Module 6: Implement Sensitivity Labels
- Module 7: Manage Microsoft 365 Copilot Extensibility
- Microsoft Purview data governance documentation

## Additional Resources
- [DLP Deployment Guide](https://learn.microsoft.com/en-us/purview/dlp-learn-about-dlp)
- [Sensitive Information Types](https://learn.microsoft.com/en-us/purview/sensitive-information-type-learn-about)
- [Endpoint DLP Overview](https://learn.microsoft.com/en-us/purview/endpoint-dlp-learn-about)
- [DLP Policy Templates](https://learn.microsoft.com/en-us/purview/dlp-policy-templates)

---
**Duration**: 45 minutes | **Level**: Intermediate | **Hands-on**: Yes | **Complexity**: Medium
