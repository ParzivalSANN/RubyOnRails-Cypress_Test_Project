describe("Frontend UI Tests", () => {
  it("Visits Home Page", () => {
    cy.visit("http://localhost:5173/");
    cy.contains("Welcome Home").should("exist");
  });

  it("Navigates to Posts Page", () => {
    cy.visit("http://localhost:5173/posts");
    cy.contains("Posts").should("exist");
  });

  it("Loads Posts from API", () => {
    cy.intercept("GET", "http://localhost:3000/api/v1/posts").as("getPosts");
    cy.visit("http://localhost:5173/posts");
    cy.wait("@getPosts").its("response.statusCode").should("eq", 200);
  });

  it("Navigates to Users Page", () => {
    cy.visit("http://localhost:5173/users");
    cy.contains("Users").should("exist");
  });
});
