import { build } from 'esbuild'

await build({
	entryPoints: ['index.js'],
	platform: 'node',
	target: 'node22',
	format: 'esm',
	bundle: true,
	packages: 'bundle',
	outfile: 'dist/index.mjs',
	minify: true,
	jsx: 'automatic',
	external: ['@aws-sdk/*'], // Only external is AWS SDK
	sourcemap: true,
	banner: {
		js: `
import { createRequire } from 'module';
import { fileURLToPath } from 'url';
import { dirname } from 'path';

const require = createRequire(import.meta.url);
const __filename = fileURLToPath(import.meta.url);
const __dirname = dirname(__filename);
    `.trim(),
	},
})
