Given("I have a valid post payload") do
  @payload = { title: "Test Post", body: "This is a test post body" }
end


Then("the response should contain the created post title") do
  expect(JSON.parse(last_response.body)["title"]).to eq(@payload[:title])
end
