package ci

import (
	"github.com/pyrlyn/ci/pipeline"
	shared "github.com/pyrlyn/ci/steps"
)

// SonarCloud and the check of the generated workflows. The tests are in tests.cue.
// A pull request starts this once, when it is opened or marked ready for review; drafts and later
// pushes start nothing. Comment `/ci` or `run ci` on the pull request to run it for the last commit
// (ci-command.yml). GitHub does not count such a run on the pull request, so `manual-result` copies
// its result to the commit.
workflows: sonarcloud: {
	name: "SonarCloud"
	on: {
		push: branches: ["main"]
		pull_request: {
			branches: ["main"]
			types:    pipeline.#PullRequestTypes
		}
		workflow_dispatch: null
	}
	permissions: contents: "read"
	concurrency: pipeline.#Concurrency & {#prefix: "sonarcloud", #push: "ref"}
	jobs: {
		workflows: pipeline.#Generated
		scan: {
			name: "SonarCloud scan"
			// Never expose the organization token to an untrusted fork or bot PR.
			if:                "github.event_name != 'pull_request' || (!github.event.pull_request.draft && github.event.pull_request.head.repo.full_name == github.repository && github.actor != 'dependabot[bot]' && github.event.pull_request.user.login != 'dependabot[bot]')"
			"runs-on":         "ubuntu-latest"
			"timeout-minutes": 15
			steps: [{
				uses: shared.#Actions.checkout.ref
				with: {
					"fetch-depth":         0
					"persist-credentials": false
				}
			}, {
				name: "SonarCloud scan"
				uses: shared.#Actions.sonar.ref
				env: {
					SONAR_TOKEN:    "${{ secrets.SONAR_TOKEN }}"
					SONAR_HOST_URL: "https://sonarcloud.io"
				}
			}]
		}
		"manual-result": pipeline.#ManualResult & {needs: ["workflows", "scan"]}
	}
}
