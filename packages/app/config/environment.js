'use strict';

module.exports = function (environment) {
  return {
    modulePrefix: 'repro-app',
    environment,
    rootURL: '/',
    locationType: 'history',
    EmberENV: { EXTEND_PROTOTYPES: false },
    APP: {},
  };
};
