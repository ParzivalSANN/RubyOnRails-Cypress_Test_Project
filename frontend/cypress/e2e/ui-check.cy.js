describe("UI Check", () => {
  it("App loads", () => {
    cy.visit("http://localhost:5173");
    cy.contains("Post").should("exist");
  });
});
