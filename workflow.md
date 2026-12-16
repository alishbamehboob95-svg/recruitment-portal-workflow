# Candidate and Recruiter Workflow

## 1. Candidate States

A candidate can move through the following states:

1. Draft – Candidate prepares the application.
2. Submitted – Candidate submits the application.
3. Under Review – Recruiter reviews the application.
4. Shortlisted – Candidate is selected for the next stage.
5. Interview Scheduled – Interview is arranged.
6. Offered – Job offer is made.
7. Hired – Candidate is hired.
8. Rejected – Application is rejected.
9. Withdrawn – Candidate withdraws the application.

## 2. Recruiter Responsibilities

The recruiter can:

- View submitted applications.
- Review candidate information.
- Move applications to Under Review.
- Shortlist candidates.
- Schedule interviews.
- Make job offers.
- Mark candidates as Hired.
- Reject applications.

## 3. Transition Permissions

| Action | Candidate | Recruiter | Viewer |
|---|---|---|---|
| Create Draft | Yes | No | No |
| Submit Application | Yes | No | No |
| View Application | Own Only | Yes | Yes |
| Review Application | No | Yes | No |
| Shortlist Candidate | No | Yes | No |
| Reject Application | No | Yes | No |
| Schedule Interview | No | Yes | No |
| Withdraw Application | Yes | No | No |

## 4. Assumptions

- This is a fictional recruitment portal.
- Candidate and recruiter workflows are proposed for this assignment.
- The supplied CSV contains 24 practice records.
- Original CSV roles are owner, agent and requester.
- Original statuses are pending, open and closed.
- Reviewer roles are recruiter and viewer.
- Candidate workflow states are additional synthetic design examples.
- Original CSV data will remain unchanged.

## 5. Permission Rules

- Candidates can manage their own applications.
- Recruiters can review and update application statuses.
- Viewers have read-only access.
- Unauthorized status changes must be rejected.