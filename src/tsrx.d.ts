// Type declarations for .tsrx module imports.
// The @tsrx/vite-plugin-react compiler handles these files at build time,
// generating named exports (export function ComponentName) for each component.
declare module "*.tsrx" {
  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  [key: string]: React.ComponentType<any>
}
