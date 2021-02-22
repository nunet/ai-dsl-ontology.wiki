<!-- MarkdownTOC levels="2,3" autolink="true" -->

- [Ontology development and deployment](#ontology-development-and-deployment)
- [Ontology language and hosting engine](#ontology-language-and-hosting-engine)
- [Experiments and RnD directions](#experiments-and-rnd-directions)

<!-- /MarkdownTOC -->

## Ontology development and deployment
<sub><a href='https://github.com/nunet-io/ai-dsl-ontology/issues/4'>discuss<a/></sub>

Based on these requirements I am thinking about the ontology development more in terms of a platform / mechanism for extendable data structures + first versions to bootstrap it rather than developing a full ontology for covering the open world of AI tasks and datatypes, which is impossible anyway. It seems that Idris will allow to build all this, mostly thanks to Type Providers and possibly Foreign Function Interfaces. While Idris allows for type checking of all functions in a program (including the external ones via type providers, if they are written in Idris), most of SNET agents will be written in other languages and therefore opaque to Idris. If we think of SNET services as "foreign functions", then an orchestrator written in AI-DSL will do a job equivalent to 'type-checking' and 'compiling' a collection of these functions into one program / workflow (both are in quotes because there will be no way to formally check the correspondence of type declarations in Idris and actual functions within SNET services). Functionality of SNET agents is currently partially described internally (in terms of input and output) as protobuf files. We will have to (initially manually) translate them into Idris type declarations and make available to the network. (Btw, there is a way to translate protobuf specifications to Haskell types (via JSON), therefore maybe it can be adapted for automatic back and forth protobuf<->Idris translation in the future.) We also we may need to put additional information to these task descriptions, e.g. reputation score of a task or resource utilization constraints. In terms of resource constraints for AI services which are not written in Idris -- and therefore no formal verification will ever be possible on them -- resource utilization will most probably be estimated based on average historic usage (some sort of accumulated telemetry data with which we are dealing with NuNet). Furthermore, resource utilization constraints may need to be exposed to all kinds of external engines. E.g. for NuNet we are using Nomad job descriptions, which describe resource utilization of a service in a (kind of) JSON file -- machines on which containers are running are also described in the same way so that to match the amount of required resources for a service and available resources on a machine.

## Ontology language and hosting engine
<sub><a href='https://github.com/nunet-io/ai-dsl-ontology/issues/5'>discuss<a/></sub>

## Experiments and RnD directions
<sub><a href='https://github.com/nunet-io/ai-dsl-ontology/issues/6'>discuss<a/></sub>

What I am thinking is some sort of framework of this kind:

<img src='images/first_direction.png' width="1200">

In any case, I am thinking of experimenting with the above with the purpose of coming up with data structure / and possibly formats which then I will use to start describing data types and task types -- so that they can be used in first experiments and further extended as we go along. (P.S. one thing that I clearly do not have an idea how to go about are task descriptions of non-Idris AI services beyond type declarations of their inputs and outputs). 