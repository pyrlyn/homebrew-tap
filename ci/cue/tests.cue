package ci

import (
	"github.com/pyrlyn/ci/pipeline"
	shared "github.com/pyrlyn/ci/steps"
)

// The tests in test/: the offline ones of scripts/sync-rtok.py on Linux first, then every cask and
// formula is loaded with Homebrew on macOS. A merge to main is what `brew update` gives to users.
// A pull request starts this once, when it is opened or marked ready for review; drafts and later
// pushes start nothing. Comment `/ci` or `run ci` on the pull request to run it for the last commit
// (ci-command.yml). GitHub does not count such a run on the pull request, so `manual-result` copies
// its result to the commit.
workflows: tests: {
	name: "tests"
	on: {
		push: branches: ["main"]
		pull_request: {
			branches: ["main"]
			types:    pipeline.#PullRequestTypes
		}
		workflow_dispatch: null
	}
	permissions: contents: "read"
	concurrency: pipeline.#Concurrency & {#prefix: "tests", #push: "ref"}
	jobs: {
		script: {
			name:              "scripts/sync-rtok.py (Linux)"
			if:                pipeline.#NotDraft
			"runs-on":         "ubuntu-latest"
			"timeout-minutes": 5
			steps: [{
				uses: shared.#Actions.checkout.ref
				with: "persist-credentials": false
			}, {
				name: "Unit tests (standard library only)"
				run:  "python3 -m unittest discover -s test"
			}]
		}
		definitions: {
			name:              "casks and formulae load in Homebrew (macOS)"
			needs:             ["script"]
			"runs-on":         "macos-latest"
			"timeout-minutes": 15
			steps: [{
				uses: shared.#Actions.checkout.ref
				with: "persist-credentials": false
			}, {
				name: "Load every definition"
				env: HOMEBREW_NO_ANALYTICS: "1"
				run: "brew ruby test/tap_definitions_test.rb"
			}]
		}
		"manual-result": pipeline.#ManualResult & {needs: ["script", "definitions"]}
	}
}
