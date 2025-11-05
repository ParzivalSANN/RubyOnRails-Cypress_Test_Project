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
describe('API Hello Uç Noktası', () => {
  it('Hello mesajı döndürür', () => {
    cy.request('GET', 'http://localhost:3000/api/v1/hello')
      .its('body')
      .should('include', { message: 'Merhaba Dünya!' })
    cy.wait(1000);
  })
})
