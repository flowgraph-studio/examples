# Flowgraph Studio examples

A small, made-up online bookshop, used to show what [Flowgraph Studio](https://flowgraph.studio) draws from a repository. It isn't a working app: the files exist to describe a system, the way they do in a real project.

Import this repository in Flowgraph Studio (**Import a repository**, then paste its address) and it offers one diagram for each of these:

| Files | Diagram |
| --- | --- |
| `docker-compose.yml` | Services |
| `k8s/*.yaml` | Kubernetes |
| `infra/*.tf` | Infrastructure (AWS) |
| `openapi.yaml` | Endpoints |
| `.github/workflows/` | GitHub Actions pipeline |
| `db/migrations/` | Data model |
| `package.json` workspaces | Package map |

## The bookshop

- **web**: the storefront.
- **api**: the catalogue, carts and orders.
- **worker**: sends order emails and updates stock, from a queue.
- **PostgreSQL** for data, **Redis** for carts and sessions, **RabbitMQ** locally and **SQS** in AWS for the queue.

## License

MIT. Use these files however you like.
