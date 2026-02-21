# Event Bus Integration: Kafka & RabbitMQ (Thrivent Interview Prep)

For integration scenarios at Thrivent, you may encounter event bus technologies like Apache Kafka and RabbitMQ. Here’s what you should know:

## Apache Kafka
- **Type:** Distributed event streaming platform (log-based)
- **Core Concepts:**
  - **Topic:** Logical channel for events/messages
  - **Partition:** Topics are split into partitions for scalability and parallelism
  - **Producer:** Publishes messages to topics
  - **Consumer:** Subscribes to topics/partitions to receive messages
  - **Broker:** Kafka server node
- **Partitioning:**
  - Enables horizontal scaling and parallel processing
  - Messages with the same key go to the same partition (ordering guarantee per partition)
  - Partition count affects throughput and consumer parallelism
- **Payload Handling:**
  - Payloads can be JSON, Avro, Protobuf, etc.
  - Schema Registry can enforce payload structure
- **Delivery Semantics:**
  - At least once (default), exactly once (with config), or at most once
- **Decision Points:**
  - How to partition (by client ID, event type, etc.)
  - Retention policy (how long messages are kept)
  - Consumer group design (parallelism, ordering needs)
  - Error handling (dead letter topics, retries)

## RabbitMQ
- **Type:** Message broker (queue-based, AMQP protocol)
- **Core Concepts:**
  - **Exchange:** Routes messages to queues (direct, topic, fanout, headers)
  - **Queue:** Stores messages until consumed
  - **Producer:** Sends messages to exchanges
  - **Consumer:** Receives messages from queues
- **Partitioning/Scalability:**
  - Achieved via multiple queues and exchanges
  - Sharding plugins or consistent hash exchanges can distribute load
- **Payload Handling:**
  - Flexible (JSON, XML, etc.)
  - No built-in schema enforcement
- **Delivery Semantics:**
  - At least once (default), can be configured for at most once
  - Supports message acknowledgments and dead letter exchanges
- **Decision Points:**
  - Exchange type (routing logic)
  - Queue design (single vs. multiple consumers)
  - Message durability and persistence
  - Error handling (dead letter queues, retries)

## Comparing Kafka & RabbitMQ
| Feature            | Kafka                        | RabbitMQ                  |
|-------------------|------------------------------|---------------------------|
| Model             | Log-based, pub/sub           | Queue-based, pub/sub      |
| Partitioning      | Native, per topic            | Via queues/exchanges      |
| Ordering          | Per partition                | Per queue                 |
| Throughput        | Very high                    | Moderate                  |
| Durability        | High (disk-based)            | Configurable              |
| Use Cases         | Event streaming, analytics   | Task queues, RPC, events  |

## When to Use Which
- **Kafka:** High-throughput, event streaming, analytics, need for replay, strict ordering per partition
- **RabbitMQ:** Task queues, complex routing, lower latency, simpler integration

## Interview Tips
- Be ready to discuss:
  - How you’d partition topics/queues for scalability and ordering
  - How payload structure is managed (schemas, validation)
  - Error handling and retries (dead letter topics/queues)
  - Integration patterns with Salesforce (e.g., CDC/Platform Events to Kafka/RabbitMQ)
- Understand trade-offs: throughput vs. latency, ordering vs. parallelism, durability vs. performance
