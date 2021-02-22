## High level requirements

### Extendability
<sub><a href='https://github.com/nunet-io/ai-dsl-ontology/issues/1'>discuss<a/></sub>

The ontology data types and AI task types should be extendable in the sense that individual service providers / users should be able to extend existing ontologies, create new types and tasks and make them available to the network. AI-DSL should be able to ingest these new types / tasks and immediately be able to do the type-checking job; The ontology of types / tasks has to be able to evolve.

### Competing versions and consensus
<sub><a href='https://github.com/nunet-io/ai-dsl-ontology/issues/2'>discuss<a/></sub>

Extend-ability will require for the system to be able to sustain multiple versions of ontology and possibly competing types and task descriptions; AI-DSL should be able to handle them within the same mechanism and without requirement for some sort of global updates -- in other words it should be "logically decentralized";

### Code-level / service-level APIs
<sub><a href='https://github.com/nunet-io/ai-dsl-ontology/issues/3'>discuss<a/></sub>

It is important that the ontology is readable / writable by different components of the SNet platform, at least AI-DSL engine itself and each SNET service separately. This is needed because some of the required descriptors of an AI service will have to be dynamically calculated at the time of calling a service and will depend on the immediate context (e.g. price of service, a machine on which it is running, possibly reputation score, etc.). It is not clear at this point how much of this functionality will be possible (and practical) to implement on Idris. Even it if is possible to implement all AI-DSL purely on Idris, it will have to interface with the world which may be 






