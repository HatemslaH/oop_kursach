'use strict';

const { safeMain, respond, sessionChecklist } = require('./_lib');

safeMain(() => {
  respond({
    additional_context: sessionChecklist,
  });
});
