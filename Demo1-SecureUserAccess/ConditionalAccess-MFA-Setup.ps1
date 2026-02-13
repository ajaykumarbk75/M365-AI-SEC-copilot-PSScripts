# ============================================================================
# DEMO 1: Secure User Access - Conditional Access & MFA Configuration
# Module: Manage Secure User Access in Microsoft 365
# Duration: ~30 minutes
# ============================================================================

# Prerequisites:
# - Microsoft Graph PowerShell SDK installed
# - Global Administrator or Conditional Access Administrator role
# - Connection to Microsoft Graph

# Install required modules
Install-Module Microsoft.Graph.Identity.SignIns -Force -AllowClobber
Import-Module Microsoft.Graph.Identity.SignIns

# Connect to Microsoft Graph
Connect-MgGraph -Scopes "Policy.ReadWrite.ConditionalAccess", "RoleManagement.ReadWrite.Directory"

# ============================================================================
# DEMO 1A: Create Conditional Access Policy - Require MFA for All Users
# ============================================================================

$params = @{
    DisplayName = "CA001: Require MFA for All Users"
    State = "enabledForReportingButNotEnforced"  # Start in report-only mode
    Conditions = @{
        ClientAppTypes = @(
            "browser"
            "mobileAppsAndDesktopClients"
            "exchangeActiveSync"
            "other"
        )
        Applications = @{
            IncludeApplications = @("All")
        }
        Users = @{
            IncludeUsers = @("All")
            ExcludeRoles = @(
                "62e90394-69f5-4237-9190-012177145e10"  # Global Administrator
            )
        }
    }
    GrantControls = @{
        Operator = "AND"
        BuiltInControls = @(
            "mfa"
        )
    }
}

$caPolicy1 = New-MgPoliciesConditionalAccessPolicy -BodyParameter $params
Write-Host "Created CA Policy: $($caPolicy1.DisplayName) with ID: $($caPolicy1.Id)"

# ============================================================================
# DEMO 1B: Create Conditional Access Policy - Block Legacy Authentication
# ============================================================================

$params2 = @{
    DisplayName = "CA002: Block Legacy Authentication"
    State = "enabled"
    Conditions = @{
        ClientAppTypes = @(
            "exchangeActiveSync"
            "other"
        )
        Applications = @{
            IncludeApplications = @("All")
        }
        Users = @{
            IncludeUsers = @("All")
        }
    }
    GrantControls = @{
        Operator = "OR"
        BuiltInControls = @(
            "block"
        )
    }
}

$caPolicy2 = New-MgPoliciesConditionalAccessPolicy -BodyParameter $params2
Write-Host "Created CA Policy: $($caPolicy2.DisplayName) with ID: $($caPolicy2.Id)"

# ============================================================================
# DEMO 1C: Create Conditional Access Policy - Risky Sign-in Detection
# ============================================================================

$params3 = @{
    DisplayName = "CA003: Require MFA for Risky Sign-in"
    State = "enabled"
    Conditions = @{
        SignInRiskLevels = @(
            "high"
            "medium"
        )
        Applications = @{
            IncludeApplications = @("All")
        }
        Users = @{
            IncludeUsers = @("All")
        }
    }
    GrantControls = @{
        Operator = "AND"
        BuiltInControls = @(
            "mfa"
        )
    }
}

$caPolicy3 = New-MgPoliciesConditionalAccessPolicy -BodyParameter $params3
Write-Host "Created CA Policy: $($caPolicy3.DisplayName) with ID: $($caPolicy3.Id)"

# ============================================================================
# DEMO 1D: Enable Microsoft Entra ID Protection - User Risk Policy
# ============================================================================

$userRiskPolicy = @{
    DisplayName = "User Risk Policy"
    State = "enabled"
    RiskLevel = @(
        "high"
    )
    MfaRegistrationRequired = $true
    IncludeUsers = @("All")
    ExcludeRoles = @(
        "62e90394-69f5-4237-9190-012177145e10"  # Global Administrator
    )
}

Write-Host "User Risk Policy configuration ready for deployment"

# ============================================================================
# DEMO 1E: Configure Multi-Factor Authentication Settings
# ============================================================================

# Get current MFA configuration
$authMethods = Get-MgPoliciesAuthenticationMethodPolicy

Write-Host "Current Authentication Methods Policy:"
Write-Host "- MFA Registration Required: $($authMethods.RegistrationEnforcement.AuthenticationMethodsRegistrationRequired)"

# Update authentication policy to enforce MFA registration
$authUpdateParams = @{
    RegistrationEnforcement = @{
        AuthenticationMethodsRegistrationRequired = "required"
    }
}

Update-MgPoliciesAuthenticationMethodPolicy -BodyParameter $authUpdateParams
Write-Host "Updated MFA registration requirement to REQUIRED"

# ============================================================================
# DEMO 1F: List All Conditional Access Policies
# ============================================================================

Write-Host "`n========== ALL CONDITIONAL ACCESS POLICIES ==========="
$allPolicies = Get-MgPoliciesConditionalAccessPolicy -PageSize 100

foreach ($policy in $allPolicies) {
    Write-Host "Policy: $($policy.DisplayName)"
    Write-Host "  - State: $($policy.State)"
    Write-Host "  - ID: $($policy.Id)"
    Write-Host ""
}

# ============================================================================
# DEMO 1G: Cleanup (Optional - Remove Test Policies)
# ============================================================================

# Uncomment to remove test policies
<#
Remove-MgPoliciesConditionalAccessPolicy -ConditionalAccessPolicyId $caPolicy1.Id
Remove-MgPoliciesConditionalAccessPolicy -ConditionalAccessPolicyId $caPolicy2.Id
Remove-MgPoliciesConditionalAccessPolicy -ConditionalAccessPolicyId $caPolicy3.Id
Write-Host "Removed test CA policies"
#>

Write-Host "`n========== DEMO 1 COMPLETED ==========="
Write-Host "Created 3 Conditional Access Policies:"
Write-Host "1. Require MFA for All Users (Report-Only Mode)"
Write-Host "2. Block Legacy Authentication (Enabled)"
Write-Host "3. Require MFA for Risky Sign-in (Enabled)"
