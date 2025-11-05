// ***********************************************************
// This example support/e2e.js is processed and
// loaded automatically before your test files.
//
// This is a great place to put global configuration and
// behavior that modifies Cypress.
//
// You can change the location of this file or turn off
// automatically serving support files with the
// 'supportFile' configuration option.
//
// You can read more here:
// https://on.cypress.io/configuration
describe("API Testi", () => {
  it("API çalışıyor mu", () => {
    cy.request("http://localhost:3000")
      .its("status")
      .should("eq", 200);
    cy.wait(1000);
  });
});
describe("Hello API", () => {
  it("Hello endpoint çalışıyor mu", () => {
    cy.request("http://localhost:3000/api/v1/hello")
      .then((response) => {
        expect(response.status).to.eq(200)
        expect(response.body).to.exist
        cy.log("Response body:", JSON.stringify(response.body))
      })
    cy.wait(1000);
  })
})


// ***********************************************************

// Import commands.js using ES2015 syntax:
import './commands'