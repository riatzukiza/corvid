# frozen_string_literal: true

module Corvid
  module Api
    module V1
      # GET /corvid/api/v1/metadata
      #
      # FHIR R4 CapabilityStatement describing this Corvid engine instance.
      # Publicly accessible discovery endpoint; does not require tenant context.
      class MetadataController < BaseController
        skip_before_action :set_tenant_context

        CAPABILITY_STATEMENT = {
          resourceType: "CapabilityStatement",
          id: "corvid",
          url: "http://localhost/corvid/api/v1/metadata",
          version: Corvid::VERSION,
          name: "CorvidCapabilityStatement",
          title: "Corvid Engine FHIR Capability Statement",
          status: "draft",
          kind: "instance",
          date: Date.current.iso8601,
          publisher: "Lakeraven",
          description: "Capability statement for the Corvid case management engine.",
          fhirVersion: "4.0.1",
          format: [ "json", "application/fhir+json" ],
          rest: [
            {
              mode: "server",
              security: {
                service: [
                  {
                    coding: [
                      {
                        system: "http://terminology.hl7.org/CodeSystem/restful-security-service",
                        code: "OAuth"
                      }
                    ]
                  }
                ],
                description: "Tenant isolation is enforced via the X-Tenant-Identifier header. " \
                             "Production deployments should authenticate and authorize requests before they reach Corvid."
              },
              resource: [
                {
                  type: "PrcEligibilityDecision",
                  profile: "https://lakeraven.com/fhir/StructureDefinition/corvid-prc-eligibility-decision",
                  interaction: [
                    { code: "read" },
                    { code: "search-type" }
                  ],
                  searchParam: [
                    { name: "person_identifier", type: "token" },
                    { name: "facility_identifier", type: "token" },
                    { name: "eligible", type: "token" },
                    { name: "decided_after", type: "date" },
                    { name: "decided_before", type: "date" }
                  ]
                }
              ],
              operation: [
                {
                  name: "check",
                  definition: "https://lakeraven.com/fhir/OperationDefinition/corvid-eligibility-check"
                }
              ]
            }
          ]
        }.freeze

        def show
          render json: CAPABILITY_STATEMENT, content_type: "application/fhir+json"
        end
      end
    end
  end
end
