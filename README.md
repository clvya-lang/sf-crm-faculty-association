# Faculty Association Membership & Chapter CRM

[![Deploy to Salesforce](https://raw.githubusercontent.com/afawcett/githubsfdeploy/master/src/main/webapp/resources/img/deploy.png)](https://githubsfdeploy.herokuapp.com?owner=clvya-lang&repo=sf-crm-faculty-association)

**Category:** Industry Vertical (Higher-Ed Association Management)  
**Salesforce API Version:** 68.0 (Winter '27)

## Overview
Higher-education faculty association CRM modeled on national faculty association operations: university chapter hierarchy, automated dues/renewal workflows, and member retention analytics.

## Architecture & Included Components
- **Custom Objects & Fields:**
- **`University_Chapter__c`** (University Chapter): 3 custom fields
- **`Membership_Renewal__c`** (Membership Renewal): 5 custom fields
- **Lightning App & Tabs:** Custom Lightning App (`Faculty Association Membership & Chapter CRM`) with dedicated tabs and a Lightning Record Page (`FlexiPage`)
- **Apex Automation & Tests:** `MembershipRenewalTrigger`, `MembershipRenewalTriggerHandler`, and `MembershipRenewalTriggerTest` (Ensures Dues Amount is greater than 0 on Paid renewals.)
- **Record-Triggered Flow:** Automated after-save Flow on `Membership_Renewal__c` (Automates renewal status updates for auto-renew enabled faculty members.)
- **Synthetic Sample Data:** Relational JSON data tree in `data/sample-data-plan.json`

## Data Model (Entity-Relationship Diagram)
```mermaid
erDiagram
    University_Chapter {
        string Name
        text Chapter_Code
        picklist Region
        number Active_Member_Count
    }
    Membership_Renewal {
        string Name
        lookup University_Chapter
        currency Dues_Amount
        picklist Renewal_Status
        date Renewal_Date
        checkbox Auto_Renew_Enabled
    }
    University_Chapter ||--o{ Membership_Renewal : "University Chapter"
```

## Quick Deploy, Seed & Test in a Scratch Org
```bash
git clone https://github.com/clvya-lang/sf-crm-faculty-association.git
cd sf-crm-faculty-association
sf org create scratch -f config/project-scratch-def.json -a sf-crm-faculty-association -d 14
sf project deploy start -o sf-crm-faculty-association
sf org assign permset -n sf_crm_faculty_association_Admin -o sf-crm-faculty-association
sf data import tree -p data/sample-data-plan.json -o sf-crm-faculty-association
sf apex run test -n MembershipRenewalTriggerTest -r human -o sf-crm-faculty-association
sf org open -o sf-crm-faculty-association
```
