# ============================================================================
# DEMO 2: Microsoft Purview Data Loss Prevention (DLP) Implementation
# Module: Implement Microsoft Purview Data Loss Prevention
# Duration: ~45 minutes
# ============================================================================

# Prerequisites:
# - Global Administrator or DLP Administrator role
# - Microsoft 365 subscription with Microsoft Purview
# - Microsoft.Graph.Security module installed

# Install required modules
Install-Module Microsoft.Graph.Security -Force -AllowClobber
Import-Module Microsoft.Graph.Security

# Connect to Microsoft Graph
Connect-MgGraph -Scopes "DlpPolicy.ReadWrite", "Classification.ReadWrite.All"

# ============================================================================
# DEMO 2A: Create DLP Policy - Protect Credit Card Numbers
# ============================================================================

$dlpPolicyBody = @{
    Name = "DLP-CreditCard-Protection"
    Description = "Prevent sharing of credit card numbers via email and Teams"
    Enabled = $false  # Start disabled for testing
    Rules = @(
        @{
            Name = "Credit Card Detection"
            Priority = 0
            RuleBlocks = $true
            ConditionGroups = @(
                @{
                    Operator = "And"
                    ConditionOperator = "Or"
                    Conditions = @(
                        @{
                            ConditionId = "SensitiveInfoType"
                            Value = "Credit Card Number"
                        }
                    )
                }
            )
            Actions = @(
                @{
                    ActionId = "NotifyUser"
                    Parameters = @(
                        @{
                            Key = "ActionSource"
                            Value = "EndpointDLP"
                        }
                    )
                },
                @{
                    ActionId = "NotifyAdmin"
                    Parameters = @()
                },
                @{
                    ActionId = "GenerateAlert"
                    Parameters = @()
                }
            )
        }
    )
    Locations = @(
        @{
            Name = "Exchange"
            Enabled = $true
        },
        @{
            Name = "Teams"
            Enabled = $true
        },
        @{
            Name = "SharePoint"
            Enabled = $true
        }
    )
}

Write-Host "DLP Policy - Credit Card Protection configuration prepared"

# ============================================================================
# DEMO 2B: Create DLP Policy - Protect Personally Identifiable Information (PII)
# ============================================================================

$dlpPolicyBody2 = @{
    Name = "DLP-PII-Protection"
    Description = "Prevent sharing of PII including SSN, passport numbers, and driver's license"
    Enabled = $false
    Rules = @(
        @{
            Name = "PII Detection Rule"
            Priority = 0
            RuleBlocks = $false  # Report-only mode
            ConditionGroups = @(
                @{
                    Operator = "And"
                    ConditionOperator = "Or"
                    Conditions = @(
                        @{
                            ConditionId = "SensitiveInfoType"
                            Value = "U.S. Social Security Number (SSN)"
                        },
                        @{
                            ConditionId = "SensitiveInfoType"
                            Value = "Passport Number"
                        },
                        @{
                            ConditionId = "SensitiveInfoType"
                            Value = "Driver's License Number"
                        }
                    )
                }
            )
            Actions = @(
                @{
                    ActionId = "NotifyUser"
                    Parameters = @(
                        @{
                            Key = "NotifyUserType"
                            Value = "OnPrevent"
                        }
                    )
                },
                @{
                    ActionId = "GenerateAlert"
                    Parameters = @()
                }
            )
        }
    )
    Locations = @(
        @{
            Name = "Exchange"
            Enabled = $true
        },
        @{
            Name = "OneDrive"
            Enabled = $true
        }
    )
}

Write-Host "DLP Policy - PII Protection configuration prepared"

# ============================================================================
# DEMO 2C: Create DLP Policy - Protect Confidential Business Data
# ============================================================================

$dlpPolicyBody3 = @{
    Name = "DLP-Confidential-Business"
    Description = "Prevent external sharing of documents marked as Confidential"
    Enabled = $false
    Rules = @(
        @{
            Name = "Confidential Content Rule"
            Priority = 0
            RuleBlocks = $true
            ConditionGroups = @(
                @{
                    Operator = "And"
                    ConditionOperator = "And"
                    Conditions = @(
                        @{
                            ConditionId = "ContentPropertyMatches"
                            Value = "Sensitivity Label = Confidential"
                        },
                        @{
                            ConditionId = "SharePointDocumentPropertyMatches"
                            Value = "Document Type = Business Critical"
                        }
                    )
                }
            )
            Actions = @(
                @{
                    ActionId = "RestrictAccess"
                    Parameters = @(
                        @{
                            Key = "RestrictAccessScope"
                            Value = "InOrganizationOnly"
                        }
                    )
                },
                @{
                    ActionId = "NotifyAdmin"
                    Parameters = @(
                        @{
                            Key = "NotificationEmail"
                            Value = "dlpadmin@contoso.onmicrosoft.com"
                        }
                    )
                }
            )
        }
    )
    Locations = @(
        @{
            Name = "SharePoint"
            Enabled = $true
        },
        @{
            Name = "OneDrive"
            Enabled = $true
        }
    )
}

Write-Host "DLP Policy - Confidential Business Data configuration prepared"

# ============================================================================
# DEMO 2D: Get All Existing DLP Policies
# ============================================================================

Write-Host "`n========== RETRIEVING DLP POLICIES ==========="

# Note: Using Security & Compliance PowerShell for actual DLP operations
# This requires separate connection to Security & Compliance endpoint

# Example of retrieving policies (requires Security & Compliance connection)
# $allDlpPolicies = Get-DlpPolicy

Write-Host "DLP Policies endpoint ready for policy retrieval"
Write-Host "Use: Get-DlpPolicy (requires Security & Compliance connection)"

# ============================================================================
# DEMO 2E: Create Sensitive Information Type (SIT)
# ============================================================================

$sitDefinition = @{
    Name = "Contoso Confidential ID"
    Description = "Custom SIT for Contoso internal confidential ID numbers"
    Pattern = "CC\d{6}"  # Matches pattern like CC123456
    IsDefault = $false
    Confidence = "High"
    MinimumConfidence = 85
}

Write-Host "Custom Sensitive Information Type (SIT) definition prepared"
Write-Host "Pattern: $($sitDefinition.Pattern)"

# ============================================================================
# DEMO 2F: Configure DLP for Microsoft Teams
# ============================================================================

$teamsDlpConfig = @{
    Name = "DLP-Teams-Channels"
    Description = "DLP policy specifically for Teams channels and messages"
    Enabled = $false
    Rules = @(
        @{
            Name = "Block Sensitive Data in Teams"
            Priority = 0
            RuleBlocks = $true
            ConditionGroups = @(
                @{
                    Operator = "And"
                    ConditionOperator = "Or"
                    Conditions = @(
                        @{
                            ConditionId = "SensitiveInfoType"
                            Value = "Credit Card Number"
                        },
                        @{
                            ConditionId = "SensitiveInfoType"
                            Value = "U.S. Social Security Number (SSN)"
                        }
                    )
                }
            )
            Actions = @(
                @{
                    ActionId = "NotifyUser"
                    Parameters = @()
                },
                @{
                    ActionId = "BlockAccess"
                    Parameters = @(
                        @{
                            Key = "AccessLevel"
                            Value = "Block"
                        }
                    )
                }
            )
        }
    )
    Locations = @(
        @{
            Name = "Teams"
            Enabled = $true
        }
    )
}

Write-Host "Teams-specific DLP policy configuration prepared"

# ============================================================================
# DEMO 2G: Configure DLP Notifications & User Overrides
# ============================================================================

$notificationConfig = @{
    EnableUserNotification = $true
    NotificationTemplate = "Default"
    AllowUserOverride = $true
    OverrideJustificationRequired = $true
    OverrideExpiration = 24  # Hours
    EmailNotificationRecipients = @(
        "dlpadmin@contoso.onmicrosoft.com",
        "securityteam@contoso.onmicrosoft.com"
    )
}

Write-Host "`nDLP Notification Configuration:"
Write-Host "- User Notification: $($notificationConfig.EnableUserNotification)"
Write-Host "- Allow User Override: $($notificationConfig.AllowUserOverride)"
Write-Host "- Override Expiration: $($notificationConfig.OverrideExpiration) hours"
Write-Host "- Email Recipients: $($notificationConfig.EmailNotificationRecipients -join ', ')"

# ============================================================================
# DEMO 2H: Export DLP Policy Template (JSON)
# ============================================================================

$dlpExportTemplate = @{
    PolicyName = "DLP-Enterprise-Template"
    CreatedDate = (Get-Date).ToString()
    Rules = @(
        @{
            Name = "Protect Credit Cards"
            SensitiveInfoTypes = @("Credit Card Number", "SWIFT Code")
            Locations = @("Exchange", "SharePoint", "Teams", "OneDrive")
            Actions = @("NotifyUser", "NotifyAdmin", "GenerateAlert")
        },
        @{
            Name = "Protect PII"
            SensitiveInfoTypes = @("U.S. Social Security Number (SSN)", "Passport Number")
            Locations = @("Exchange", "OneDrive")
            Actions = @("NotifyUser", "GenerateAlert")
        },
        @{
            Name = "Protect Business Data"
            KeywordMatches = @("CONFIDENTIAL", "RESTRICTED", "PROPRIETARY")
            Locations = @("SharePoint", "OneDrive")
            Actions = @("RestrictAccess", "NotifyAdmin")
        }
    )
}

$dlpExportTemplate | ConvertTo-Json -Depth 10 | Out-File -FilePath "DLP-Policy-Template.json"
Write-Host "DLP Policy template exported to DLP-Policy-Template.json"

# ============================================================================
# DEMO 2I: Enable Endpoint DLP
# ============================================================================

$endpointDlpConfig = @{
    Name = "Endpoint-DLP-Configuration"
    Description = "Protect sensitive data on managed devices"
    Enabled = $false
    ManagedDevicesPlatforms = @(
        "Windows",
        "macOS"
    )
    MonitoredActivities = @(
        "CopyToRemovableMedia",
        "CopyToNetworkShare",
        "PrintDocument",
        "CloudUpload",
        "UnallowedBrowserAccess"
    )
}

Write-Host "`nEndpoint DLP Configuration prepared"
Write-Host "Managed Platforms: $($endpointDlpConfig.ManagedDevicesPlatforms -join ', ')"
Write-Host "Monitored Activities:"
$endpointDlpConfig.MonitoredActivities | ForEach-Object { Write-Host "  - $_" }

# ============================================================================
# DEMO 2J: Summary & Next Steps
# ============================================================================

Write-Host "`n========== DEMO 2 CONFIGURATION SUMMARY ==========="
Write-Host "Prepared the following DLP policies:"
Write-Host "1. Credit Card Protection - Blocks sharing via email/Teams"
Write-Host "2. PII Protection - Detects SSN, passport, driver's license"
Write-Host "3. Confidential Business Data - Restricts external sharing"
Write-Host "4. Teams-specific DLP - Protects Teams channels"
Write-Host ""
Write-Host "Additional configurations:"
Write-Host "- User notifications enabled with override capability"
Write-Host "- Custom SIT definition prepared"
Write-Host "- Endpoint DLP configured for managed devices"
Write-Host "- DLP policy template exported to JSON"

Write-Host "`n========== DEPLOYMENT READY ==========="
Write-Host "All configurations prepared and ready for deployment"
Write-Host "Enable policies one by one in report-only mode for testing"
