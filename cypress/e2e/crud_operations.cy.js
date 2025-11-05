describe('CRUD İşlemleri', () => {
  let createdPostId;

  it('yeni bir kaynak oluşturmalı', () => {
    cy.request('POST', '/api/v1/posts', { title: 'New Post', body: 'This is a new post.' })
      .then((response) => {
        expect(response.status).to.equal(201);
        createdPostId = response.body.id;
      });
    cy.wait(1000);
  });

  it('bir kaynağı okumalı', () => {
    cy.request(`/api/v1/posts/${createdPostId}`)
      .its('status')
      .should('equal', 200);
    cy.wait(1000);
  });

  it('bir kaynağı güncellemelisiniz', () => {
    cy.request('PUT', `/api/v1/posts/${createdPostId}`, { title: 'Updated Post', body: 'This post has been updated.' })
      .its('status')
      .should('equal', 200);
    cy.wait(1000);
  });

  it('bir kaynağı silmeli', () => {
    cy.request('DELETE', `/api/v1/posts/${createdPostId}`)
      .its('status')
      .should('equal', 204);
    cy.wait(1000);
  });
});
