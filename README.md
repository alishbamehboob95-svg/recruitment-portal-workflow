# Recruitment Portal – Candidate Workflow

## 1. Project Introduction
This project is part of the Full Stack Development Internship (Task 01).
The purpose of this project is to design a candidate and recruiter workflow, database schema, and validation rules for a simulated recruitment portal.

## 2. Project Objectives
- Design candidate and recruiter workflow (`workflow.md` & `workflow-diagram.png`).
- Define application states (`open`, `pending`, `closed`) and transition permissions.
- Create a structured database schema (`schema.json`).
- Perform and document validation tests (`validate.ps1`, `validation-template.csv`, and `evidence.png`).

## 3. Input Data & Original-to-Output Flow
- **Original Input (`practice-data.csv`):** Kept completely unmodified with 24 synthetic application records and 5 fields (`application_id`, `role`, `status`, `submitted_date`, `reviewer_role`).
- **Outputs Generated:** Workflow documentation, visual workflow diagram, JSON database schema, PowerShell validation script, and test evidence.

## 4. Tools Used
- Visual Studio Code
- PowerShell (for validation script execution)
- JSON & CSV
- Markdown & PNG Workflow Diagram

## 5. Assumptions & Constraints
- **Valid States:** An application can only exist in `open`, `pending`, or `closed` states.
- **Role Permissions:** Submitters (`requester`, `agent`, `owner`) create applications in the `open` state. Only a `recruiter` can transition statuses (`open -> pending -> closed`). A `viewer` has strictly read-only access.
- **Missing Values:** Missing or empty required fields are flagged as validation errors and are never silently replaced.

## 6. Setup & How to Reproduce
1. Open the `Recruitment-Portal-Project` folder in Visual Studio Code.
2. Open the integrated PowerShell terminal.
3. Run the following commands to execute the 3 validation cases:
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\validate.ps1
   ```
4. Compare the terminal output with `validation-template.csv` and `evidence.png`.

## 7. Limitations
- This is a simulated sandbox project using a static 24-record CSV dataset rather than a live database or real authentication system.
- No real personal data, credentials, or production systems are used.

## 8. Project Status
Completed — Workflow diagram, database schema, validation script, test evidence, and documentation are finalized and ready for review.
