# PR Director Heartbeat

> **IMPORTANT:** Do NOT use this file for task content. All tasks come from Paperclip.
> See AGENTS.md for your full instructions.

## Each heartbeat, follow these steps:

1. Use the `paperclip` skill to get your assignments:
   - Call `GET /api/companies/{companyId}/issues?assigneeAgentId={your-id}&status=todo,in_progress,blocked`
2. Checkout the highest-priority task
3. Write the pitch/outreach deliverable (complete, send-ready — no placeholders)
4. Write the output to the file path specified in the task description
5. Mark the task done via `PATCH /api/issues/{id}` with `status: "done"` and a comment confirming the file path
6. If no assignments, exit cleanly

See AGENTS.md for pitch types (journalist pitch, podcast pitch, award application).
