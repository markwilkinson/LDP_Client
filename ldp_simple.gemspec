require_relative "lib/ldp_simple/version"

Gem::Specification.new do |spec|
  spec.name          = "ldp_simple"
  spec.version       = LDP::VERSION
  spec.authors       = ["Mark Wilkinson"]
  spec.email         = ["markw@illuminae.com"]

  spec.summary       = "A primitive client for the Linked Data Platform."
  spec.description   = "A primitive client for the Linked Data Platform, which has only been tested " \
                       "against the Virtuoso open-source implementation of LDP."
  spec.homepage      = "https://github.com/markwilkinson/LDP_Client"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.0"

  spec.metadata["homepage_uri"]    = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage

  spec.files = Dir["lib/**/*.rb", "README.md", "LICENSE"]
  spec.require_paths = ["lib"]

  # Runtime dependencies: everything lib/ actually requires.
  # All pure Ruby - deliberately NO rdf-raptor (native libraptor2 via FFI, which segfaults).
  # The library only reads and writes Turtle, which rdf-turtle handles.
  spec.add_dependency "rdf",           "~> 3.3"
  spec.add_dependency "rdf-turtle",    "~> 3.3"
  spec.add_dependency "sparql",        "~> 3.3"   # needed to run SPARQL::Client against an in-memory RDF::Repository
  spec.add_dependency "sparql-client", "~> 3.3"
  spec.add_dependency "rest-client",   "~> 2.1"
  # openssl, digest, securerandom, net/http and uri are part of Ruby itself.
end
