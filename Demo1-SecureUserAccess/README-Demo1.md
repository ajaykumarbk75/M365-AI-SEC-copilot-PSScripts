# DEMO 1: Secure User Access - Conditional Access & MFA

## Overview
This demo demonstrates how to implement secure user access in Microsoft 365 using Conditional Access policies and Multi-Factor Authentication (MFA).

## Learning Objectives
- Create Conditional Access policies
- Implement MFA requirements
- Block legacy authentication
- Configure risk-based authentication
- Enable Microsoft Entra ID Protection

## What You'll Learn
1. **Conditional Access Basics**: Protect your organization by enforcing security requirements before granting access
2. **MFA Implementation**: Require multi-factor authentication for users and risky scenarios
3. **Legacy Authentication Blocking**: Prevent security breaches from older authentication protocols
4. **Risk-Based Policies**: Dynamically require additional authentication based on sign-in risk

## Prerequisites
- Global Administrator or Conditional Access Administrator role
- Microsoft Graph PowerShell SDK installed
- Microsoft 365 subscription with Entra ID Premium P1 or P2

## Installation & Setup

### Step 1: Install Required Modules
```powershell
Install-Module Microsoft.Graph.Identity.SignIns -Force -AllowClobber
Install-Module Microsoft.Graph.Authentication -Force -AllowClobber
```

### Step 2: Connect to Microsoft Graph
```powershell
Import-Module Microsoft.Graph.Identity.SignIns
Connect-MgGraph -Scopes "Policy.ReadWrite.ConditionalAccess", "RoleManagement.ReadWrite.Directory"
```

### Step 3: Run the Demo Script
```powershell
.\ConditionalAccess-MFA-Setup.ps1
```

## Demo Scenarios Covered

### Scenario 1: Require MFA for All Users
- **Purpose**: Enforce MFA across the organization
- **Configuration**: Applied to all users except Global Admins
- **Mode**: Report-only (safe to test)
- **Expected Result**: MFA required on next login attempt

### Scenario 2: Block Legacy Authentication
- **Purpose**: Prevent security breaches from older protocols
- **Targets**: Exchange ActiveSync and other legacy protocols
- **Status**: Enabled (enforced)
- **Expected Result**: Legacy clients blocked from accessing Microsoft 365

### Scenario 3: Risky Sign-in Detection
- **Purpose**: Extra security when unusual sign-in patterns detected
- **Trigger**: Medium and high-risk sign-in events
- **Action**: Require MFA
- **Expected Result**: Additional authentication challenge for risky logins

## Validation Steps

1. **Check Policies Created**:
```powershell
Get-MgPoliciesConditionalAccessPolicy -PageSize 100
```

2. **Test MFA Enforcement** (non-admin user):
   - Sign out from Microsoft 365
   - Attempt to sign in
   - Verify MFA prompt appears

3. **Test Legacy Authentication Block**:
   - Try connecting with older email client (Outlook 2013)
   - Verify connection is blocked

4. **Review Sign-in Logs**:
   - Navigate to Azure AD > Sign-in logs
   - Filter by "Conditional Access"
   - Review which policies were applied

## Expected Outcomes

✅ Three Conditional Access policies created  
✅ MFA enforcement enabled for standard users  
✅ Legacy authentication blocked  
✅ Risk-based authentication configured  
✅ MFA registration requirement enforced  

## Key Metrics to Monitor

| Metric | Description |
|--------|-------------|
| Policy Coverage | % of users affected by policies |
| MFA Adoption | % of users with MFA enabled |
| Blocked Sign-ins | Number of legacy auth attempts blocked |
| Risk-based Auth | Number of risky sign-ins requiring MFA |

## Security Best Practices Applied

1. ✓ Start in report-only mode before enforcement
2. ✓ Exclude privileged accounts from certain policies
3. ✓ Block legacy authentication entirely
4. ✓ Require MFA for risky scenarios
5. ✓ Enforce MFA registration for all users

## Troubleshooting

### Issue: "Policy.ReadWrite.ConditionalAccess scope not granted"
**Solution**: Reconnect to Graph with correct scopes:
```powershell
Disconnect-MgGraph
Connect-MgGraph -Scopes "Policy.ReadWrite.ConditionalAccess"
```

### Issue: "User cannot sign in after MFA policy applied"
**Solution**: This is expected. Verify MFA is set up at https://myapps.microsoft.com, then retry.

### Issue: "403 Forbidden error when creating policy"
**Solution**: Verify you have Conditional Access Admin or Global Admin role:
```powershell
Get-MgUserMemberOf -UserId (Get-MgContext).Account.Id
```

## Next Steps

1. Test policies in report-only mode for 1-2 weeks
2. Monitor sign-in logs for impact
3. Gradually move policies to "Enabled" state
4. Configure exceptions for service accounts if needed
5. Implement Privileged Identity Management (PIM) for admin accounts

## Related Training Modules
- Module 2: Manage Secure User Access in Microsoft 365
- Module 3: Manage Permissions, Roles, and Role Groups
- Microsoft Entra ID Protection documentation

## Additional Resources
- [Conditional Access Documentation](https://learn.microsoft.com/en-us/entra/identity/conditional-access/overview)
- [MFA Deployment Best Practices](https://learn.microsoft.com/en-us/entra/identity/authentication/howto-mfa-best-practices)
- [Entra ID Protection Overview](https://learn.microsoft.com/en-us/entra/id-protection/overview-identity-protection)

---
**Duration**: 30 minutes | **Level**: Intermediate | **Hands-on**: Yes
