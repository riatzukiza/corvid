# frozen_string_literal: true

require "test_helper"

class Corvid::Api::V1::MetadataControllerTest < ActionDispatch::IntegrationTest
  test "show returns a FHIR R4 CapabilityStatement" do
    get "/corvid/api/v1/metadata"

    assert_response :success
    assert_equal "application/fhir+json", response.media_type

    body = JSON.parse(response.body)
    assert_equal "CapabilityStatement", body["resourceType"]
    assert_equal "draft", body["status"]
    assert_equal "instance", body["kind"]
    assert_equal "4.0.1", body["fhirVersion"]
    assert_includes body["format"], "json"
    assert body["rest"].is_a?(Array)
    assert_equal 1, body["rest"].size

    server = body["rest"].first
    assert_equal "server", server["mode"]

    resource_types = server["resource"].map { |r| r["type"] }
    assert_includes resource_types, "Patient"
    assert_includes resource_types, "PrcReferral"
    assert_includes resource_types, "EligibilityChecklist"
    assert_includes resource_types, "PrcEligibilityDecision"
  end

  test "show does not require X-Tenant-Identifier header" do
    get "/corvid/api/v1/metadata", headers: {}
    assert_response :success
  end
end
