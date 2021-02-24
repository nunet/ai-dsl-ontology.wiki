<!-- MarkdownTOC levels="2,3" autolink="true" -->

- [High level requirements](#high-level-requirements)
	- [Extendability discuss](#extendability-discuss)
	- [Competing versions and consensus discuss](#competing-versions-and-consensus-discuss)
	- [Code-level / service-level APIs discuss](#code-level--service-level-apis-discuss)
- [Key AI Agents properties discuss](#key-ai-agents-properties-discuss)
- [Footnotes](#footnotes)

<!-- /MarkdownTOC -->

## High level requirements

### Extendability <sup><a href='https://github.com/nunet-io/ai-dsl-ontology/issues/1'>discuss</a></sup>

The ontology data types and AI task types should be extendable in the sense that individual service providers / users should be able to extend existing ontologies, create new types and tasks and make them available to the network. AI-DSL should be able to ingest these new types / tasks and immediately be able to do the type-checking job; The ontology of types / tasks has to be able to evolve.

### Competing versions and consensus <sup><a href='https://github.com/nunet-io/ai-dsl-ontology/issues/2'>discuss</a></sup>

Extend-ability will require for the system to be able to sustain multiple versions of ontology and possibly competing types and task descriptions; AI-DSL should be able to handle them within the same mechanism and without requirement for some sort of global updates -- in other words it should be "logically decentralized";

### Code-level / service-level APIs <sup><a href='https://github.com/nunet-io/ai-dsl-ontology/issues/3'>discuss</a></sup>

It is important that the ontology is readable / writable by different components of the SNet platform, at least AI-DSL engine itself and each SNET service separately. This is needed because some of the required descriptors of an AI service will have to be dynamically calculated at the time of calling a service and will depend on the immediate context (e.g. price of service, a machine on which it is running, possibly reputation score, etc.). It is not clear at this point how much of this functionality will be possible (and practical) to implement on Idris. Even it if is possible to implement all AI-DSL purely on Idris, it will have to interface with the world, input from network and mutable states -- operations that may fail in run-time no matter how careful type checking is done during compile time<sup>[1](#footnote1)</sup>:.

## Key AI Agents properties <sup><a href='https://github.com/nunet-io/ai-dsl-ontology/issues/7'>discuss</a></sup>

Initially, the description of each AI service should include at least these properties:

* Input and output data structures and types
* Financial cost of service
* Time of computation
* Computational resource cost
* Quality of results

Most probably it is possible to express and reason about this data with Idris. It is clear however, that in order to enable interaction with SingularityNET agents (and NuNet adapters) (see [appropriate section]((./AI-DSL%20requirements#interfacing-singularitynet-agents-and-nunet-adaptors-to-ai-dsl-discuss)), all above properties have to be made accessible outside Idris and therefore supported by the code-level / service-level APIs which, in turn will depend on data structures and infrastructure (see [section](./AI-DSL%20requirements#data-structures-and-infrastructure-discuss)).


## Footnotes
<a name="footnote1">[1]</a> : [Resource-dependent Algebraic Effects](https://www.type-driven.org.uk/edwinb/papers/dep-eff.pdf), Edwin Brady In proceedings of TFP 2014


