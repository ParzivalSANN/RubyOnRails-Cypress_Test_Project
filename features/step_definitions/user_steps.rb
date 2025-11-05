Given("I have a valid user payload") do
  @payload = {
    user: {
      email: "test_#{Time.now.to_i}@mail.com",
      password: "password123"
    }
  }
end

Then("the user creation response status should be {int}") do |status|
  expect(last_response.status).to eq(status)
end

Then("the response should contain the created user email") do
  expect(last_response.body).to include(@payload[:user][:email])
end
