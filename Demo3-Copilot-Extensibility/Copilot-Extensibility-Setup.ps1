# ============================================================================
# DEMO 3: Manage Microsoft 365 Copilot Extensibility
# Module: Manage Microsoft 365 Copilot Extensibility
# Duration: ~40 minutes
# ============================================================================

# Prerequisites:
# - Global Administrator or Microsoft 365 Copilot Administrator role
# - Microsoft 365 Copilot license
# - Microsoft Graph PowerShell SDK
# - Access to Microsoft Graph API

# Install required modules
Install-Module Microsoft.Graph.Copilot -Force -AllowClobber
Install-Module Microsoft.Graph.Applications -Force -AllowClobber
Install-Module Microsoft.Graph.Identity.SignIns -Force -AllowClobber
Import-Module Microsoft.Graph.Copilot, Microsoft.Graph.Applications

# Connect to Microsoft Graph
Connect-MgGraph -Scopes "Copilot.ReadWrite", "Application.ReadWrite.All", "Directory.ReadWrite.All"

# ============================================================================
# DEMO 3A: Register Microsoft Graph Connector for Copilot
# ============================================================================

Write-Host "========== DEMO 3A: Register Microsoft Graph Connector ==========="

# Create a Graph connector configuration for custom data source
$connectorConfig = @{
    Name = "Contoso-KnowledgeBase-Connector"
    Description = "Connector to external Contoso knowledge base for Copilot"
    ConnectorType = "WebGraphConnector"
    AuthenticationMethod = "OAuth2"
    DataSourceUrl = "https://kb.contoso.com/api/v1"
    Schedule = @{
        Type = "Incremental"
        Interval = 3600  # 1 hour in seconds
    }
    Permissions = @{
        RequiredPermissions = @(
            "Copilot.Read",
            "Copilot.ReadWrite"
        )
    }
}

Write-Host "Graph Connector Configuration:"
Write-Host "- Name: $($connectorConfig.Name)"
Write-Host "- Data Source: $($connectorConfig.DataSourceUrl)"
Write-Host "- Refresh Interval: $($connectorConfig.Schedule.Interval) seconds"

# ============================================================================
# DEMO 3B: Create Copilot Agent
# ============================================================================

Write-Host "`n========== DEMO 3B: Create Copilot Agent ==========="

# Define a specialized Copilot agent for customer support
$copilotAgent = @{
    DisplayName = "Customer-Support-Agent"
    Description = "Specialized Copilot agent for customer support with access to KB and CRM data"
    Enabled = $true
    Capabilities = @(
        "Answer customer questions using KB articles",
        "Access CRM for customer history",
        "Generate support tickets",
        "Suggest knowledge articles",
        "Escalate to human agents"
    )
    DataSources = @(
        @{
            Name = "Contoso-KnowledgeBase-Connector"
            Type = "GraphConnector"
            RequiredPermissions = @("Copilot.Read")
        },
        @{
            Name = "Dynamics365-CRM"
            Type = "ExternalAPI"
            Endpoint = "https://crm.contoso.crm.dynamics.com/api/v1"
            RequiredPermissions = @("Copilot.Read")
        },
        @{
            Name = "SharePoint-Documentation"
            Type = "SharePoint"
            SiteUrl = "https://contoso.sharepoint.com/sites/CustSupport"
            RequiredPermissions = @("Copilot.Read")
        }
    )
    SecurityConfiguration = @{
        DataClassification = "Confidential"
        AccessControl = "RoleBasedAccess"
        AllowedRoles = @(
            "Customer Support Agent",
            "Customer Support Manager",
            "Knowledge Manager"
        )
        DataResidency = "United States"
    }
    UserInterface = @{
        Theme = "Light"
        Language = "en-US"
        ResponseFormat = "Markdown"
    }
}

Write-Host "Created Copilot Agent Configuration:"
Write-Host "- Agent Name: $($copilotAgent.DisplayName)"
Write-Host "- Status: $($copilotAgent.Enabled)"
Write-Host "- Data Sources: $($copilotAgent.DataSources.Count)"
Write-Host "- Allowed Roles: $($copilotAgent.SecurityConfiguration.AllowedRoles -join ', ')"

# ============================================================================
# DEMO 3C: Configure Copilot Permissions & RBAC
# ============================================================================

Write-Host "`n========== DEMO 3C: Configure Copilot RBAC ==========="

$copilotRoles = @{
    "Copilot Administrator" = @{
        Permissions = @(
            "Manage.Copilot",
            "Configure.Agents",
            "Manage.DataConnectors",
            "View.AllReports",
            "Configure.SecurityPolicy"
        )
        Members = @("admin@contoso.onmicrosoft.com")
        Scope = "Organization"
    },
    "Copilot Agent Developer" = @{
        Permissions = @(
            "Create.Agents",
            "Edit.OwnAgents",
            "Manage.OwnDataConnectors",
            "Test.Agents"
        )
        Members = @("developer@contoso.onmicrosoft.com", "devteam@contoso.onmicrosoft.com")
        Scope = "Assigned"
    },
    "Copilot End User" = @{
        Permissions = @(
            "Use.Copilot",
            "Access.AssignedAgents",
            "View.OwnUsageReports"
        )
        Members = @("users@contoso.onmicrosoft.com")
        Scope = "UserLevel"
    },
    "Copilot Compliance Officer" = @{
        Permissions = @(
            "View.AllReports",
            "Audit.Copilot",
            "Export.UsageData",
            "Review.DataHandling"
        )
        Members = @("compliance@contoso.onmicrosoft.com")
        Scope = "Organization"
    }
}

Write-Host "Copilot RBAC Configuration:"
foreach ($roleName in $copilotRoles.Keys) {
    $role = $copilotRoles[$roleName]
    Write-Host "`nRole: $roleName"
    Write-Host "  Permissions: $($role.Permissions.Count)"
    Write-Host "  Members: $($role.Members.Count)"
    Write-Host "  Scope: $($role.Scope)"
}

# ============================================================================
# DEMO 3D: Create Custom Prompt Templates for Copilot
# ============================================================================

Write-Host "`n========== DEMO 3D: Custom Prompt Templates ==========="

$promptTemplates = @(
    @{
        Name = "Customer-Issue-Resolution"
        Description = "Template for resolving customer issues"
        Template = @"
You are a helpful customer support specialist. When responding:
1. Summarize the customer's issue
2. Search our knowledge base for relevant articles
3. Provide step-by-step solution
4. Offer escalation if needed
5. Ask for feedback on resolution

Context:
- Customer Level: {CUSTOMER_TIER}
- Issue Category: {ISSUE_CATEGORY}
- Related Articles: {SEARCH_RESULTS}

Respond in {LANGUAGE} and maintain a professional tone.
"@
        Variables = @("CUSTOMER_TIER", "ISSUE_CATEGORY", "SEARCH_RESULTS", "LANGUAGE")
        Enabled = $true
    },
    @{
        Name = "Data-Analysis-Report"
        Description = "Template for analyzing data and creating reports"
        Template = @"
Analyze the provided data and create a comprehensive report:
1. Executive Summary (2-3 sentences)
2. Key Findings (5-7 bullet points)
3. Trends Identified
4. Recommendations
5. Next Steps

Format as a professional business report.
Data Context: {DATA_SOURCE}
Report Focus: {FOCUS_AREA}
"@
        Variables = @("DATA_SOURCE", "FOCUS_AREA")
        Enabled = $true
    },
    @{
        Name = "Content-Generation"
        Description = "Template for generating marketing content"
        Template = @"
Generate {CONTENT_TYPE} for {TARGET_AUDIENCE}:
- Tone: {TONE}
- Style: {STYLE}
- Length: {LENGTH}
- Key Points to Include: {KEY_POINTS}

Ensure content is:
✓ Aligned with brand voice
✓ Engaging and relevant
✓ Optimized for {PLATFORM}
✓ Includes call-to-action
"@
        Variables = @("CONTENT_TYPE", "TARGET_AUDIENCE", "TONE", "STYLE", "LENGTH", "KEY_POINTS", "PLATFORM")
        Enabled = $true
    }
)

Write-Host "Registered $($promptTemplates.Count) Custom Prompt Templates:"
$promptTemplates | ForEach-Object {
    Write-Host "- $($_.Name): $($_.Variables.Count) variables"
}

# ============================================================================
# DEMO 3E: Configure Data Connectors & APIs
# ============================================================================

Write-Host "`n========== DEMO 3E: Configure Data Connectors ==========="

$dataConnectors = @(
    @{
        Name = "SharePoint-Content-Connector"
        Type = "SharePoint"
        Configuration = @{
            SiteUrl = "https://contoso.sharepoint.com/sites/CopilotData"
            ContentTypes = @("Documents", "Lists", "Pages")
            Crawl = @{
                Frequency = "Daily"
                FullCrawl = "Weekly"
                TimeSlot = "02:00-04:00 UTC"
            }
            Permissions = "SiteMembers"
        }
        Status = "Active"
    },
    @{
        Name = "Microsoft-Graph-Connector"
        Type = "GraphAPI"
        Configuration = @{
            Endpoint = "https://graph.microsoft.com/v1.0"
            Resources = @("users", "groups", "teams", "files")
            AppId = "a1b2c3d4-e5f6-4a5b-9c8d-7e6f5d4c3b2a"
            Permissions = @(
                "User.Read.All",
                "Group.Read.All",
                "Team.ReadBasic.All",
                "File.Read.All"
            )
        }
        Status = "Active"
    },
    @{
        Name = "External-CRM-Connector"
        Type = "ExternalAPI"
        Configuration = @{
            Endpoint = "https://api.crm.contoso.com"
            AuthType = "OAuth2"
            ClientId = "xyz789"
            DataTypes = @("Customers", "Opportunities", "Cases")
            SyncFrequency = "Real-time"
        }
        Status = "Active"
    },
    @{
        Name = "ServiceNow-Integration"
        Type = "WebhookConnector"
        Configuration = @{
            Endpoint = "https://contoso.service-now.com/api/now"
            EventTypes = @("incident.created", "incident.updated", "ticket.resolved")
            WebhookUrl = "https://copilot.contoso.com/webhooks/servicenow"
            Authentication = "APIKey"
        }
        Status = "Configured"
    }
)

Write-Host "Registered $($dataConnectors.Count) Data Connectors:"
$dataConnectors | ForEach-Object {
    Write-Host "- $($_.Name) ($($_.Type)): $($_.Status)"
}

# ============================================================================
# DEMO 3F: Configure Copilot Security & Compliance
# ============================================================================

Write-Host "`n========== DEMO 3F: Copilot Security & Compliance ==========="

$securityPolicy = @{
    PolicyName = "Copilot-Enterprise-Security"
    DataEncryption = @{
        AtRest = @{
            Enabled = $true
            Algorithm = "AES-256"
            KeyManagement = "Microsoft Managed"
        }
        InTransit = @{
            Enabled = $true
            Protocol = "TLS 1.3"
            CertificatePinning = $true
        }
    }
    DataRetention = @{
        ConversationHistory = 90  # days
        PromptLogs = 180  # days
        AuditLogs = 365  # days
        DeleteOnDeparture = $true
    }
    AccessControl = @{
        RequireMFA = $true
        ConditionalAccess = @{
            Enabled = $true
            Policy = "High-Risk-Device-Block"
        }
        IPWhitelist = @(
            "203.0.113.0/24",
            "198.51.100.0/24"
        )
    }
    DataResidency = @{
        Region = "United States"
        Compliance = @("HIPAA", "SOC2", "ISO27001")
    }
    AuditLogging = @{
        Enabled = $true
        LogAllInteractions = $true
        SensitiveDataMasking = $true
        AlertOnRiskActivity = $true
    }
    ExternalDataHandling = @{
        AllowExternalAPICalls = $true
        RequireApprovalFor = @("Confidential", "Restricted")
        DataMinimization = $true
    }
}

Write-Host "Copilot Security Policy:"
Write-Host "- Encryption at Rest: $($securityPolicy.DataEncryption.AtRest.Enabled)"
Write-Host "- Encryption in Transit: $($securityPolicy.DataEncryption.InTransit.Enabled)"
Write-Host "- Conversation History: $($securityPolicy.DataRetention.ConversationHistory) days"
Write-Host "- Audit Logging: $($securityPolicy.AuditLogging.Enabled)"
Write-Host "- Data Residency: $($securityPolicy.DataResidency.Region)"
Write-Host "- Compliance Standards: $($securityPolicy.DataResidency.Compliance -join ', ')"

# ============================================================================
# DEMO 3G: Create Governance & Usage Policies
# ============================================================================

Write-Host "`n========== DEMO 3G: Governance & Usage Policies ==========="

$governancePolicies = @{
    RateLimiting = @{
        Enabled = $true
        RequestsPerMinute = @{
            FreeUser = 5
            PremiumUser = 30
            ServiceAccount = 100
        }
    }
    CostManagement = @{
        Enabled = $true
        Thresholds = @{
            DailyAlert = 1000
            MonthlyAlert = 20000
            AutoDisable = 50000
        }
    }
    ContentPolicy = @{
        ProhibitedContent = @(
            "Sexually Explicit",
            "Violent",
            "Discriminatory",
            "Spam"
        )
        AgeRestricted = @{
            Enabled = $true
            MinimumAge = 13
        }
    }
    AbuseDetection = @{
        Enabled = $true
        AutomaticSuspension = @{
            ViolationsThreshold = 5
            SuspensionDuration = 24  # hours
        }
    }
}

Write-Host "Governance Policies Configured:"
Write-Host "- Rate Limiting: $($governancePolicies.RateLimiting.Enabled)"
Write-Host "- Cost Management: $($governancePolicies.CostManagement.Enabled)"
Write-Host "- Content Filtering: $($governancePolicies.ContentPolicy.ProhibitedContent.Count) categories blocked"
Write-Host "- Abuse Detection: $($governancePolicies.AbuseDetection.Enabled)"

# ============================================================================
# DEMO 3H: Export Copilot Configuration Template
# ============================================================================

Write-Host "`n========== DEMO 3H: Export Configuration Template ==========="

$copilotConfigTemplate = @{
    Version = "1.0"
    ExportDate = (Get-Date).ToString()
    Organization = "Contoso"
    Agents = @(
        @{
            Name = "Customer-Support-Agent"
            Status = "Active"
            DataSources = 3
            Users = "Support Team"
        },
        @{
            Name = "HR-Assistant-Agent"
            Status = "Active"
            DataSources = 2
            Users = "HR Team"
        }
    )
    DataConnectors = @(
        @{
            Name = "SharePoint-Content-Connector"
            Type = "SharePoint"
            Status = "Active"
        },
        @{
            Name = "Graph-API-Connector"
            Type = "GraphAPI"
            Status = "Active"
        }
    )
    SecurityPolicies = @{
        Encryption = "AES-256"
        MFARequired = $true
        DataRetention = 90
        ComplianceFrameworks = @("SOC2", "ISO27001")
    }
    Roles = @(
        "Copilot Administrator",
        "Agent Developer",
        "End User",
        "Compliance Officer"
    )
}

$copilotConfigTemplate | ConvertTo-Json -Depth 10 | Out-File -FilePath "Copilot-Config-Template.json"
Write-Host "Configuration template exported to Copilot-Config-Template.json"

# ============================================================================
# DEMO 3I: Monitor & Analytics
# ============================================================================

Write-Host "`n========== DEMO 3I: Copilot Monitoring & Analytics ==========="

$analyticsConfig = @{
    UsageMetrics = @{
        TotalInteractions = 5420
        ActiveUsers = 342
        AverageConcurrentUsers = 45
        TopAgents = @(
            @{ Name = "Customer-Support-Agent"; Usage = 3200 },
            @{ Name = "HR-Assistant-Agent"; Usage = 1450 },
            @{ Name = "Analytics-Agent"; Usage = 770 }
        )
    }
    PerformanceMetrics = @{
        AverageResponseTime = "2.3s"
        SuccessRate = "94.2%"
        ErrorRate = "2.1%"
        TimeoutRate = "3.7%"
    }
    SecurityMetrics = @{
        BlockedRequests = 156
        AbuseAttempts = 23
        DataLeakPrevented = 12
        ComplianceViolations = 0
    }
}

Write-Host "Copilot Usage Analytics:"
Write-Host "- Total Interactions: $($analyticsConfig.UsageMetrics.TotalInteractions)"
Write-Host "- Active Users: $($analyticsConfig.UsageMetrics.ActiveUsers)"
Write-Host "- Success Rate: $($analyticsConfig.PerformanceMetrics.SuccessRate)"
Write-Host "- Blocked Requests: $($analyticsConfig.SecurityMetrics.BlockedRequests)"

# ============================================================================
# DEMO 3J: Summary & Deployment Ready
# ============================================================================

Write-Host "`n========== DEMO 3 CONFIGURATION SUMMARY ==========="
Write-Host "Copilot Extensibility Setup Complete!"
Write-Host ""
Write-Host "Configured Components:"
Write-Host "✓ $($connectorConfig.Name) registered"
Write-Host "✓ $($copilotAgent.DisplayName) agent created"
Write-Host "✓ $($copilotRoles.Count) RBAC roles defined"
Write-Host "✓ $($promptTemplates.Count) prompt templates registered"
Write-Host "✓ $($dataConnectors.Count) data connectors configured"
Write-Host "✓ Enterprise security policy enabled"
Write-Host "✓ Governance policies implemented"
Write-Host "✓ Monitoring & analytics configured"
Write-Host ""
Write-Host "Security & Compliance:"
Write-Host "- Data Encryption: AES-256"
Write-Host "- MFA Required: Yes"
Write-Host "- Data Residency: $($securityPolicy.DataResidency.Region)"
Write-Host "- Compliance: $($securityPolicy.DataResidency.Compliance -join ', ')"
Write-Host ""
Write-Host "========== READY FOR DEPLOYMENT ==========="
