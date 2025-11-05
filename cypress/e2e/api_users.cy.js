describe('API Kullanıcı oluşturma', () => {
  it('kullanıcıyı başarıyla oluşturur', () => {
    cy.request('POST', 'http://localhost:3000/api/v1/users', {
      user: {
        email: `test${Date.now()}@mail.com`,
        password: "12345678",
        password_confirmation: "12345678"
      }
    }).then((res) => {
      expect(res.status).to.eq(201)
      expect(res.body.email).to.include('@')
    })
    cy.wait(1000);
  })
})
