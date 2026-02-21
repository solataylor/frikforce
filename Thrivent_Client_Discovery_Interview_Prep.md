# Thrivent Interview Prep: Client Discovery (Salesforce) Team

## Interview Overview
- **Date/Time:** Friday, 2/27 at 9am CST (10am EST)
- **Panel:**
  - Lucas De Souza – Principal Engineer (Java Background)
  - Joshua King – Sr. Salesforce Engineer
  - Managers: Suchitra and Stephanie
- **Team:** Client Data Discovery ("Jedi Team")
- **Product Area:** Salesforce CRM, client onboarding, data capture
- **Collaboration:** Frequent interface with the Client Financial Planning ("Force Team")—a Java-focused group supporting advanced planning tools and integrations.

---

## Coding Exercise: TDD Shopping Cart (Apex)
- **Format:** Interactive, hands-on coding in VS Code with Apex test classes
- **Approach:** Test-Driven Development (TDD)
- **Scenario:** Given 6 prewritten unit tests for a ShoppingCart class, guide the interviewer through implementing code to make each test pass.
- **Tests:**
  1. Is the cart empty?
  2. Add an item
  3. Manage item quantities and calculations for multiple items
  4. Retrieve price of a single item
  5. Calculate total price for multiple items
  6. Edge/validation scenario (e.g., negative quantity)
- **Expectations:**
  - Clearly verbalize reasoning and approach
  - Interpret each test, identify required methods, and incrementally implement functionality
  - Demonstrate analytical thinking and communication

---

## Technical Focus & Integration Patterns
### Salesforce Integration Service Notification Options
- **Platform Events:** Real-time, event-driven notifications; external systems subscribe via Streaming API (CometD).
- **Change Data Capture (CDC):** Publishes record-level changes as events; subscribe via Streaming API.
- **Outbound Messaging:** Declarative SOAP notifications triggered by workflow/process builder.
- **REST Push (Callouts):** Apex/Flow makes HTTP callouts to external REST endpoints.
- **Integration Service Polling:** External service polls Salesforce for changes via API.
- **External Services & Named Credentials:** Declarative or Apex-based invocation of external APIs.

**Choosing the Right Option:**
- Real-time/event-driven: Platform Events, CDC
- Simple notifications: Outbound Messaging
- Custom logic/payloads: REST Push
- Batch/legacy: Polling
- Declarative: External Services

**Key Considerations:**
- Reliability, error handling, security (OAuth, Named Credentials)
- Coordination with Java/Financial Planning team for end-to-end integration

---

### Event Bus Technologies: Kafka & RabbitMQ
- **Kafka:**
  - Distributed event streaming (log-based)
  - Partitioning for scalability and ordering (by client ID, event type, etc.)
  - Payloads: JSON, Avro, Protobuf; schema registry for structure
  - Delivery: At least once (default), exactly once (configurable)
  - Use for high-throughput, replay, strict ordering per partition
- **RabbitMQ:**
  - Queue-based message broker (AMQP)
  - Exchanges/queues for routing and partitioning
  - Payloads: Flexible, no built-in schema enforcement
  - Delivery: At least once (default), supports dead letter queues
  - Use for task queues, complex routing, lower latency

**Decision Points:**
- Partitioning strategy (scalability, ordering)
- Payload structure and validation
- Error handling (dead letter topics/queues)
- Integration patterns with Salesforce (CDC/Platform Events to Kafka/RabbitMQ)
- Trade-offs: throughput vs. latency, ordering vs. parallelism, durability vs. performance

---

## Team & Business Context
- **Client Discovery Team (Salesforce):**
  - 6 members (1 FTE, 5 contractors)
  - Focused on capturing and managing client data at the start of the advice journey
  - Innovating data collection (e.g., iPad forms, cross-org integration)
  - Reducing redundant data entry
  - Supporting pre- and post-meeting client workflows
  - Building new frameworks for data collection and stakeholder feedback
- **Client Financial Planning Team (Java):**
  - 7 FTEs, 1 contractor
  - Delivers advanced financial planning (tax, retirement, college)
  - Supports fee-for-service model and vendor integrations (Holistic Plan, Social Security Pro, College Aid Pro, Dinkytown calculators)
  - Migrating codebases to GitHub
  - You will interface with this team for cross-functional projects and integrations

---

## Preparation Checklist
- Review Apex TDD patterns and syntax
- Practice explaining code and test-driven reasoning
- Brush up on Salesforce data model and CRM workflows
- Understand how Salesforce integrates with external planning tools (Java team)
- Review event-driven integration patterns (Platform Events, CDC, Kafka, RabbitMQ)
- Prepare questions about:
  - Data integration challenges
  - Team growth and roadmap
  - Stakeholder feedback processes
  - Collaboration with the Financial Planning team
- Be ready to discuss:
  - How you approach TDD in Salesforce
  - Experience with client onboarding and CRM data flows
  - Strategies for cross-team collaboration
  - Event bus design and integration trade-offs

---

## Resources
- [Lucas De Souza LinkedIn](https://www.linkedin.com/in/lucas-desouza-79b67b108/)
- [Possible Joshua King LinkedIn](https://www.linkedin.com/in/joshuakking/)

**Tip:** Focus on clear communication, incremental problem-solving, and how your TDD and integration approach improves code quality and team velocity. Be prepared to discuss how you would work with both Salesforce and Java teams to deliver integrated client solutions.
