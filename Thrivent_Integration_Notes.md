# Integration Service & Event Notification Options (Thrivent Interview Prep)

For the Client Discovery (Salesforce) role, you may need to interact with an integration service to synchronize data or trigger workflows between Salesforce and external systems (e.g., the Financial Planning Java team). Here are the main options for notifying or integrating with such a service:

## 1. Platform Events (Salesforce)
- **What:** Custom event objects published in Salesforce, designed for event-driven architecture.
- **How:**
  - Publish events from Apex, Process Builder, or Flow.
  - External systems subscribe via CometD (Streaming API) or Platform Event Connectors.
- **Use Cases:** Real-time integration, loosely coupled systems, async notifications.
- **Pros:**
  - Near real-time
  - Scalable, reliable delivery
  - Decouples producers/consumers
- **Cons:**
  - Requires external subscriber infrastructure
  - Delivery is at-least-once (may need deduplication)

## 2. Change Data Capture (CDC)
- **What:** Salesforce feature that publishes record-level changes (create, update, delete, undelete) as events.
- **How:**
  - Subscribe via Streaming API (CometD)
  - External integration service receives change events for specified objects
- **Use Cases:** Data synchronization, audit, downstream processing
- **Pros:**
  - Near real-time
  - Out-of-the-box for standard/custom objects
  - Includes before/after values
- **Cons:**
  - Requires subscriber infrastructure
  - Throughput limits

## 3. Outbound Messaging
- **What:** Declarative workflow action that sends SOAP messages to external endpoints when records change.
- **How:**
  - Configure in Workflow Rules or Process Builder
  - External service must expose a SOAP endpoint
- **Use Cases:** Simple, reliable notifications
- **Pros:**
  - No code required
  - Built-in retry logic
- **Cons:**
  - SOAP only (not REST)
  - Limited payload customization

## 4. REST Push (Callouts)
- **What:** Apex code or Flow makes HTTP callouts to external REST endpoints when events occur.
- **How:**
  - Triggered by Apex triggers, Process Builder, or Flow
  - Can POST event data to integration service
- **Use Cases:** Real-time push, custom payloads, RESTful integrations
- **Pros:**
  - Flexible, supports REST
  - Can include custom logic
- **Cons:**
  - Synchronous callout limits
  - Error handling/retries must be coded

## 5. Integration Service Polling
- **What:** External integration service periodically polls Salesforce for changes (via REST/SOAP API or Bulk API).
- **How:**
  - Scheduled jobs in integration service query Salesforce for new/changed records
- **Use Cases:** When push is not possible, or for batch processing
- **Pros:**
  - Simple to implement on consumer side
  - No need for Salesforce event setup
- **Cons:**
  - Not real-time (depends on polling interval)
  - Can be inefficient, API usage limits

## 6. External Services & Named Credentials
- **What:** Salesforce can invoke external APIs declaratively via External Services, or securely via Named Credentials.
- **How:**
  - Use Flow, Process Builder, or Apex to call external endpoints
- **Use Cases:** Orchestrating business processes across systems
- **Pros:**
  - Secure, declarative options
  - Supports REST/SOAP
- **Cons:**
  - Still requires event or trigger to initiate

---

## Choosing the Right Option
- **Real-time, event-driven:** Platform Events or CDC
- **Simple notifications:** Outbound Messaging
- **Custom logic/payloads:** REST Push (Apex callouts)
- **Batch or legacy:** Polling
- **Declarative integration:** External Services

**Tip:** For Thrivent, be ready to discuss:
- When to use each pattern
- How to ensure reliability and error handling
- Security considerations (Named Credentials, OAuth)
- How you’d coordinate with the Java/Financial Planning team for end-to-end integration
