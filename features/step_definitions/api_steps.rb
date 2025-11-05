When("I send a GET request to {string}") do |path|
  get path
end

When("I send a POST request to {string}") do |path|
  post path, @payload.to_json, { 'CONTENT_TYPE' => 'application/json' }
end

Then("the response status should be {int}") do |status|
  expect(last_response.status).to eq(status)
end

Then("the response body should contain {string}") do |text|
  expect(last_response.body).to include(text)
end
