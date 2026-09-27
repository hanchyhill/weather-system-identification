// Run weather generation on 16.18 while nwp remains the live push scheduler.
// WEATHER_OUTPUT_ROOT and WEATHER_COLD_ROOT are set by the staging launcher.
const { apps } = require('./ecosystem.weather-business.config.js');

module.exports = {
  apps: apps.filter(({ name }) => name !== 'weather-push-schedule'),
};
