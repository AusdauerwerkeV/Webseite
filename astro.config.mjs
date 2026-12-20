// @ts-check
import { defineConfig } from 'astro/config';

const repositoryName = 'Webseite';
const isGitHubActions = process.env.GITHUB_ACTIONS === 'true';
const isLiveRepository = process.env.GITHUB_REPOSITORY === 'AusdauerwerkeV/Webseite-live';

export default defineConfig({
	site: isLiveRepository
		? 'https://www.ausdauerwerk-ev.de'
		: 'https://ausdauerwerkev.github.io',
	base: isGitHubActions && !isLiveRepository ? `/${repositoryName}` : '/',
});
