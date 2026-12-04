import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  outputFileTracingIncludes: {
    '/api/audit': ['./node_modules/playwright-core/browsers.json'],
  },
};

export default nextConfig;
