// SDK_VERSION must equal "version" in package.json. It is a literal rather than an import because the
// published code runs from lib/, where a relative path to package.json does not resolve.
export const SPConfig = Object.freeze({
  SDK_VERSION: '0.3.0',
});
