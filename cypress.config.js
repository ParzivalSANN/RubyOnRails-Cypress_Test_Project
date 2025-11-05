module.exports = {
  e2e: {
    baseUrl: 'http://localhost:3000',
    video: true,
    setupNodeEvents(on, config) {
      // implement node event listeners here
      
    },
    e2e: {
  defaultCommandTimeout: 6000,
  video: true,
  screenshotOnRunFailure: true,
},
  },
};
