# Microsoft 365 Copilot Security & Compliance Training
## Complete Demo Series Overview

### Training Path Information
- **Course Name**: Prepare Security and Compliance to Support Microsoft 365 Copilot
- **Duration**: 8 Hours (+ hands-on demos)
- **Level**: Intermediate to Advanced
- **Format**: Lecture + Hands-on Demonstrations

---

## Demo 1: Secure User Access with Conditional Access & MFA
**Location**: `Demo1-SecureUserAccess/`

### What It Covers
This demo implements **Module 2: Manage Secure User Access in Microsoft 365**

#### Key Topics
- Conditional Access policies
- Multi-Factor Authentication (MFA)
- Risk-based authentication
- Legacy authentication blocking
- Microsoft Entra ID Protection

#### Files Included
- **ConditionalAccess-MFA-Setup.ps1**: Complete PowerShell script with 7 demo scenarios
- **README-Demo1.md**: Comprehensive guide with validation steps

#### What You'll Learn
1. Create three different Conditional Access policies
2. Require MFA for standard users (report-only mode)
3. Block legacy authentication protocols
4. Implement risk-based MFA challenges
5. Configure authentication method policies
6. Monitor and audit CA policies

#### Expected Duration
- 30 minutes execution
- 15 minutes for testing and validation

#### Security Outcomes
✅ Enforce MFA across organization  
✅ Eliminate legacy authentication attacks  
✅ Risk-based adaptive access  
✅ Reduced unauthorized access attempts  
✅ Improved security posture  

---

## Demo 2: Microsoft Purview Data Loss Prevention (DLP)
**Location**: `Demo2-DLP-Implementation/`

### What It Covers
This demo implements **Module 5: Implement Microsoft Purview Data Loss Prevention**

#### Key Topics
- DLP policy creation
- Sensitive information types
- Data protection across locations
- User notifications and overrides
- Endpoint DLP
- Policy templates and monitoring

#### Files Included
- **DLP-Policy-Setup.ps1**: Complete PowerShell script with 10 configuration scenarios
- **README-Demo2.md**: Detailed guide with troubleshooting

#### What You'll Learn
1. Create DLP policies for credit cards and PII
2. Protect business-critical data
3. Configure Teams-specific DLP
4. Set up Endpoint DLP for managed devices
5. Create custom sensitive information types
6. Configure user notifications with override capability
7. Export DLP policy templates
8. Monitor policy violations

#### Protected Data Types
- **Financial**: Credit cards, bank routing, SWIFT codes
- **Personal**: SSN, passport, driver's license
- **Business**: Confidential documents, proprietary data

#### Expected Duration
- 45 minutes execution
- 20 minutes for testing and validation

#### Security Outcomes
✅ Prevent credit card exposure  
✅ Protect PII from accidental sharing  
✅ Control confidential data access  
✅ Endpoint protection for devices  
✅ Audit trail of all violations  

---

## Demo 3: Copilot Extensibility & Governance
**Location**: `Demo3-Copilot-Extensibility/`

### What It Covers
This demo implements **Module 7: Manage Microsoft 365 Copilot Extensibility**

#### Key Topics
- Microsoft Graph Connectors
- Custom Copilot agents
- Role-based access control (RBAC)
- Prompt templates
- Data connectors and APIs
- Security and compliance policies
- Governance and usage policies
- Monitoring and analytics

#### Files Included
- **Copilot-Extensibility-Setup.ps1**: Complete PowerShell script with 10 configuration sections
- **README-Demo3.md**: Advanced guide with security checklist

#### What You'll Learn
1. Register Microsoft Graph Connectors
2. Create specialized Copilot agents
3. Implement RBAC with 4 role types
4. Design custom prompt templates
5. Configure data connectors (SharePoint, Graph, CRM, ServiceNow)
6. Apply enterprise security policies
7. Implement governance and rate limiting
8. Monitor Copilot usage and performance
9. Export configuration templates
10. Set up analytics and reporting

#### Copilot Agents Created
- **Customer Support Agent**: KB + CRM access
- Extensible framework for additional agents

#### Data Connectors Configured
- SharePoint Content Connector
- Microsoft Graph API Connector
- External CRM API Connector
- ServiceNow Webhook Connector

#### Expected Duration
- 40 minutes execution
- 25 minutes for testing and validation

#### Security Outcomes
✅ Secure agent infrastructure  
✅ Least-privilege access control  
✅ Data encryption (AES-256)  
✅ Audit logging for compliance  
✅ Governance and cost controls  

---

## Quick Start Guide

### Prerequisites for All Demos
- Windows PowerShell 5.1 or PowerShell 7.x
- Global Administrator or equivalent role
- Microsoft 365 subscription (Enterprise)
- Internet connectivity
- Text editor or VS Code

### Installation Steps

#### 1. Install PowerShell Modules
```powershell
# Demo 1: Conditional Access
Install-Module Microsoft.Graph.Identity.SignIns -Force

# Demo 2: DLP
Install-Module Microsoft.Graph.Security -Force
Install-Module ExchangeOnlineManagement -Force

# Demo 3: Copilot Extensibility
Install-Module Microsoft.Graph.Copilot -Force
Install-Module Microsoft.Graph.Applications -Force
```

#### 2. Connect to Microsoft 365
```powershell
# For Demo 1
Connect-MgGraph -Scopes "Policy.ReadWrite.ConditionalAccess"

# For Demo 2
Connect-IPPSSession

# For Demo 3
Connect-MgGraph -Scopes "Copilot.ReadWrite", "Application.ReadWrite.All"
```

#### 3. Run Each Demo Script
```powershell
cd "Demo1-SecureUserAccess"
.\ConditionalAccess-MFA-Setup.ps1

cd "Demo2-DLP-Implementation"
.\DLP-Policy-Setup.ps1

cd "Demo3-Copilot-Extensibility"
.\Copilot-Extensibility-Setup.ps1
```

---

## Learning Path Progression

### Beginner Foundation
- Understand Microsoft 365 architecture
- Review security fundamentals
- Explore Entra ID basics

### Intermediate (This Training)
1. **Demo 1**: Implement secure user access patterns
2. **Demo 2**: Apply data protection strategies
3. **Demo 3**: Extend and govern Copilot

### Advanced
- Multi-tenant scenarios
- Complex DLP workflows
- Advanced agent development
- Custom connector creation

---

## Key Learning Outcomes

### Security & Access
✓ Configure modern authentication with MFA  
✓ Implement risk-based conditional access  
✓ Eliminate legacy authentication vulnerabilities  
✓ Create least-privilege access models  

### Data Protection
✓ Deploy DLP across Microsoft 365 locations  
✓ Detect and prevent sensitive data exposure  
✓ Implement endpoint protection  
✓ Create custom sensitive information types  

### Copilot Integration
✓ Create specialized Copilot agents  
✓ Connect external data sources securely  
✓ Implement governance and controls  
✓ Monitor usage and compliance  

### Compliance & Governance
✓ Audit all security and access events  
✓ Meet regulatory requirements  
✓ Implement cost controls  
✓ Enable secure Copilot extensibility  

---

## Demo Configuration Summary

| Feature | Demo 1 | Demo 2 | Demo 3 |
|---------|--------|--------|--------|
| Policies Created | 3 CA | 4 DLP | Custom agents |
| Users Affected | All users | All locations | Specific groups |
| Enforcement Mode | Report + Enabled | Report + Enabled | Report-only |
| Admin Alerts | Yes | Yes | Yes |
| Audit Logging | Yes | Yes | Yes |
| User Notifications | Yes | Yes | Yes |
| Compliance | Entra ID | DLP | Graph API |

---

## Validation Checklist

### Post-Demo 1: Conditional Access
- [ ] 3 CA policies created successfully
- [ ] MFA enforcement verified in test
- [ ] Legacy auth blocking tested
- [ ] Policies visible in Entra ID admin portal
- [ ] Sign-in logs show CA application

### Post-Demo 2: DLP
- [ ] 4 DLP policies configured
- [ ] Sensitive info types detected
- [ ] User notifications functional
- [ ] Admin alerts received
- [ ] Compliance portal reports generated

### Post-Demo 3: Copilot Extensibility
- [ ] Connectors registered and syncing
- [ ] Agents accessible to users
- [ ] RBAC enforced correctly
- [ ] Security policies active
- [ ] Analytics dashboard populated

---

## Troubleshooting Quick Reference

### Common Issues

**Module Installation Fails**
```powershell
# Update NuGet provider first
Install-PackageProvider -Name NuGet -Force
```

**Graph Permissions Insufficient**
```powershell
Disconnect-MgGraph
Connect-MgGraph -Scopes "Policy.ReadWrite.ConditionalAccess", "RoleManagement.ReadWrite.Directory"
```

**Policy Not Applying**
- Verify policy is not in report-only mode
- Check rule conditions
- Confirm user is in target scope
- Review exclusion lists

**DLP Not Detecting Data**
- Verify sensitive info type is correct
- Test with known samples
- Check policy is enabled
- Review detection rules

**Copilot Agent Not Responding**
- Verify connector is active
- Check data source connectivity
- Review security policies
- Test API permissions

---

## Additional Resources

### Microsoft Learn Paths
- [Microsoft 365 Copilot Learning](https://learn.microsoft.com/en-us/training/paths/m365-copilot-get-started/)
- [Identity and Access Management](https://learn.microsoft.com/en-us/training/paths/identity-access-management/)
- [Data Protection & Governance](https://learn.microsoft.com/en-us/training/paths/data-protection-governance/)

### Official Documentation
- [Conditional Access Policies](https://learn.microsoft.com/en-us/entra/identity/conditional-access/overview)
- [Microsoft Purview DLP](https://learn.microsoft.com/en-us/purview/dlp-learn-about-dlp)
- [Copilot Extensions](https://learn.microsoft.com/en-us/microsoft-365-copilot/extensions)
- [Microsoft Graph API](https://learn.microsoft.com/en-us/graph/overview)

### Video Tutorials
- Conditional Access Overview
- DLP Implementation Guide
- Copilot Security Best Practices

---

## Training Completion Checklist

### Knowledge Verification
- [ ] Understand Conditional Access policy structure
- [ ] Can explain DLP rule components
- [ ] Know how to create Copilot agents
- [ ] Understand RBAC principles
- [ ] Familiar with security best practices

### Hands-on Experience
- [ ] Completed Demo 1 successfully
- [ ] Completed Demo 2 successfully
- [ ] Completed Demo 3 successfully
- [ ] Tested policies in lab environment
- [ ] Validated configurations in admin portals

### Certification Readiness
- [ ] Reviewed all training materials
- [ ] Completed all demos
- [ ] Tested configurations
- [ ] Understood compliance requirements
- [ ] Ready for assessment

---

## Support & Next Steps

### Getting Help
- Review README files in each demo folder
- Check troubleshooting sections
- Consult official Microsoft documentation
- Contact your training administrator

### After Training
1. Deploy demos to non-production environment first
2. Test with pilot group of users
3. Monitor for issues and feedback
4. Gradually expand to production
5. Document any customizations

### Continuous Learning
- Stay updated on Microsoft 365 features
- Review security advisories
- Attend advanced training
- Participate in Microsoft community
- Contribute to internal knowledge base

---

## Course Information

**Training Provider**: Microsoft 365 Security & Compliance  
**Course Level**: Intermediate  
**Total Duration**: 8 hours (lecture) + 1.5 hours (demos)  
**Last Updated**: February 2026  
**Version**: 1.0  

---

**Ready to begin? Start with Demo 1 in the Demo1-SecureUserAccess folder!**
