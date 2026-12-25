// Viewer-request rewrite so Hugo "pretty URLs" resolve against a private S3 origin:
//   /posts/foo/ -> /posts/foo/index.html
//   /posts/foo  -> /posts/foo/index.html  (no file extension)
function handler(event) {
  var request = event.request;
  var uri = request.uri;
  if (uri.endsWith('/')) {
    request.uri += 'index.html';
  } else if (!uri.split('/').pop().includes('.')) {
    request.uri += '/index.html';
  }
  return request;
}
