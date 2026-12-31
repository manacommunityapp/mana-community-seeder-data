function fn() {
  return {
    baseUrl: karate.properties['karate.baseUrl'] || 'http://localhost:8080',
    residentBasic: karate.properties['karate.residentBasic'] || ''
  };
}
