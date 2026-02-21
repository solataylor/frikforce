# Thrivent Interview Prep: Practice Management & DAX (Digital Advisor Experience) Team

## Interview Overview
- **Date/Time:** Tuesday, 2/24 at 10am CST (11am EST)
- **Panel:**
  - Evan Kennedy – Staff Engineer ([LinkedIn](https://www.linkedin.com/in/evan-kennedy-8705748/))
  - Kyle Johnson – Sr. Engineer ([LinkedIn](https://www.linkedin.com/in/kyle-johnson-aa711ab8/))
- **Team:** Practice Management & DAX
- **Product Area:** Salesforce CRM, custom Java services, advisor/employee/team data, integrations

---

## Role Focus & Responsibilities
- Design and develop critical technology solutions (Salesforce + Java)
- Deep expertise in OOP, API-driven architecture, and integration patterns
- Mentor junior engineers, shape engineering standards, and contribute to DevOps maturity
- Collaborate with product, engineering, and vendor teams
- Promote CI/CD, observability, and code quality

---

## Technical Focus Areas
### Salesforce Engineering
- LWC (Lightning Web Components) design and architecture
- Apex patterns and best practices
- Multi-org/enterprise Salesforce environments
- REST API integrations (inbound/outbound)
- Code quality, test strategies, performance

### Java & Integration
- Custom Java microservices for data movement and transformation
- Reading from Kafka, RabbitMQ, or DB sources
- Data transformation and pushing to Salesforce via REST APIs
- Partitioning, consumer groups, offsets (Kafka)
- RabbitMQ basics and integration

### DevOps & CI/CD
- GitHub Actions, branching strategies
- Automated testing pipelines (JEST, Apex, Playwright)
- Improving deployment reliability
- Observability, logging, monitoring

### Testing & Quality
- JEST, Apex, Playwright automation
- Functional and A/B testing strategies
- Secure coding, coverage, and observability

### Collaboration & Leadership
- Mentoring, coaching, and setting standards
- Working with POs/PMs, handling ambiguity and deadlines
- Influencing technical decisions and team processes

---

## Preparation Checklist
- Refresh Salesforce: LWC, Apex, Integration Patterns
- Review Java OOP, microservices, and REST API design
- Understand Kafka/RabbitMQ integration with Salesforce
- Review DevOps concepts: GitHub Actions, CI/CD, observability
- Prepare examples of:
  - Mentoring/influencing others
  - Handling ambiguity, deadlines, and pushback
  - UI architecture breakdown (LWC → Apex → Integration)
- Think through:
  - End-to-end data flows (Java → Kafka/RabbitMQ → Salesforce)
  - REST API design and error handling
  - Code quality and test automation
  - DevOps improvements and metrics

---


## Key Interview Topics & Sample Questions with Answers

### 1. Technical Architecture
**Q:** How do you design scalable, resilient solutions?
**A:** I start by identifying business requirements and expected load, then design modular, loosely coupled components. I use patterns like microservices for scalability, implement retries and circuit breakers for resilience, and leverage cloud-native features (e.g., container orchestration, managed databases). I document the architecture and review it with stakeholders to ensure alignment.

### 2. Salesforce Integration
**Q:** How do you connect Salesforce with Java microservices?
**A:** I typically use REST APIs for integration. Java services expose REST endpoints or consume Salesforce REST APIs using OAuth for authentication. For real-time sync, I use Platform Events or CDC in Salesforce, with Java services subscribing via Streaming API or polling as needed. I ensure robust error handling, logging, and use Named Credentials in Salesforce for secure outbound calls.

### 3. LWC Design
**Q:** How do you architect a UI and tie it to server-side logic?
**A:** I design LWCs to be modular and reusable, using custom events for communication. LWCs interact with Apex controllers for server-side logic, using @wire or imperative Apex calls. I ensure data is validated both client- and server-side, and use Lightning Data Service when possible for efficiency. I document component APIs and use Jest for unit testing.

### 4. Data Integration (Kafka/RabbitMQ)
**Q:** How do you handle Kafka/RabbitMQ, partitioning, and data sync?
**A:** For Kafka, I partition topics by key fields (e.g., client ID) to ensure ordering and scalability. Consumer groups allow parallel processing. For RabbitMQ, I use exchanges and queues to route messages appropriately. I implement idempotency and deduplication to handle retries, and use dead letter queues/topics for error handling. Data is transformed and pushed to Salesforce via REST APIs.

### 5. DevOps
**Q:** How do you improve CI/CD, testing, and deployment reliability?
**A:** I use GitHub Actions for automated builds, tests, and deployments. I enforce code reviews and branching strategies (e.g., feature branches, PRs). Automated tests (Jest, Apex, Playwright) run in the pipeline, and I use static analysis for code quality. I monitor deployments with logs and alerts, and use feature flags or canary releases for safe rollouts.

### 6. Mentoring
**Q:** How do you coach junior engineers and set standards?
**A:** I provide regular feedback, pair programming, and code reviews. I share best practices, create documentation, and encourage questions. I help set up onboarding guides and run knowledge-sharing sessions. I lead by example, demonstrating clean code and test-driven development.

### 7. Collaboration
**Q:** How do you work with POs/PMs and handle tough conversations?
**A:** I maintain open communication, clarify requirements early, and set realistic expectations. If deadlines are tight, I prioritize work and communicate risks. I respectfully push back when needed, offering alternatives or phased delivery. I document decisions and ensure alignment across teams.

### 8. UI Architecture Breakdown
**Q:** Can you walk through an example UI architecture from LWC to backend integration?
**A:** Sure. The LWC collects user input and fires a custom event. The parent LWC calls an Apex method, which processes the data and, if needed, makes a callout to a Java microservice via REST. The microservice processes or enriches the data and returns a response, which is surfaced back to the UI. I ensure each layer is tested and errors are handled gracefully.

---

## Resources
- [Evan Kennedy LinkedIn](https://www.linkedin.com/in/evan-kennedy-8705748/)
- [Kyle Johnson LinkedIn](https://www.linkedin.com/in/kyle-johnson-aa711ab8/)

**Tip:** Emphasize your experience with custom development, integration patterns, DevOps, and mentoring. Be ready to discuss end-to-end architecture, code quality, and how you drive continuous improvement in engineering teams.
