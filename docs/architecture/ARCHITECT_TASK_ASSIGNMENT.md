# Architect Task Assignment (v0.1)

## Frontend work package

| Area | Owner | Deliverable Files | Done Criteria |
|---|---|---|---|
| App shell and routing | Frontend Team | `frontend/src/app.tsx`, `frontend/src/pages/home/index.tsx` | App boots in H5 and mini-program with home page rendered |
| Learning dashboard UI | Frontend Team | `frontend/src/pages/home/index.tsx` | Shows study stats cards and quick actions |
| Practice flow pages | Frontend Team | `frontend/src/pages/practice/*` | Start, answer, result flow completed |
| Parent analytics pages | Frontend Team | `frontend/src/pages/records/*` | Calendar, stats, history visible |

## Backend work package

| Area | Owner | Deliverable Files | Done Criteria |
|---|---|---|---|
| Auth and family binding | Backend Team | `backend/src/modules/auth/*` | Student/parent login and binding APIs are available |
| Textbook upload and parse | Backend Team | `backend/src/modules/textbook/*` | Upload metadata and parse task workflow works |
| Practice and scoring | Backend Team | `backend/src/modules/practice/*` | Generate questions, answer, finish and scoring works |
| Community and ranking | Backend Team | `backend/src/modules/community/*` | Posts, comments, leaderboard APIs work |

## Collaboration contract
- Frontend integrates with OpenAPI generated client from backend specs.
- Backend returns strict JSON schema and error codes.
- Shared domain enums live in `docs/architecture/domain-enums.md`.
