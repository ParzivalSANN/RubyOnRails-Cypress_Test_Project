describe("Posts CRUD", () => {
  beforeEach(() => {
    cy.log("--- Starting beforeEach: Cleaning database ---");
    // DB'yi temizle
    cy.request("POST", "http://localhost:3000/api/v1/testing_support/clean_database");

    cy.log("--- Seeding data ---");
    // Her testten önce DB'ye bir tane post ekle
    cy.request("POST", "http://localhost:3000/api/v1/posts", {
      post: { title: "Seed Post", body: "Seed Body" },
    });

    cy.log("--- Visiting page ---");
    cy.visit("http://localhost:5173");
  });

  it("creates a post", () => {
    cy.get('[data-cy="title-input"]').type("Created Post");
    cy.get('[data-cy="body-input"]').type("Created Body");
    cy.wait(2000);
    cy.get('[data-cy="submit-btn"]').click();
    cy.wait(2000);
    cy.contains("Created Post").should("be.visible");
  });

  it("reads posts list", () => {
    cy.contains("Posts").should("be.visible");
    cy.wait(2000);
    cy.get('[data-cy="post-item"]', { timeout: 10000 }).should("exist");
  });

  it("updates a post", () => {
    cy.get('[data-cy="edit-btn"]', { timeout: 10000 }).first().click();
    cy.wait(2000);
    cy.get('[data-cy="title-input"]')
      .clear()
      .type("Updated Title");
    cy.wait(2000);
    cy.get('[data-cy="submit-btn"]').click();
    cy.wait(2000);
    cy.contains("Updated Title").should("be.visible");
  });

  it("deletes a post", () => {
    cy.get('[data-cy="delete-btn"]', { timeout: 10000 }).first().click();
    cy.wait(2000);
    cy.contains("Seed Post").should("not.exist");
  });
});

describe("UI Check", () => {
  it("App loads", () => {
    cy.visit("http://localhost:5173");
    cy.contains("Post").should("exist");
  });
});

