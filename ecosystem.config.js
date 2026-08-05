
module.exports = {
    apps: [{
      name: 'botflayer',
      script: './cli.js',
      cwd: './backend/',
      watch: false,
      env: {
        "NODE_ENV": "production",
      }
    }]
  };
