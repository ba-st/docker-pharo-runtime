"Iceberg can't load code using gitlocal:// when the HEAD of the clone is detached, as in the pull requests of
GitHub Actions. It takes the description of the HEAD, like 'Detached at b03982d', as the name of a commit to
check out. When the repository is already there, there is nothing to check out."

| method source patched |

method := IceMetacelloRepositoryAdapter >> #fetchPackageNamed:.
source := method sourceCode.
patched := source
	copyReplaceAll: '| commitish |'
	with: '| commitish |
	projectVersion = self repository head description ifTrue: [ ^ self ].'.
patched = source ifTrue: [ self error: 'Cannot patch IceMetacelloRepositoryAdapter>>#fetchPackageNamed:, it has changed' ].
IceMetacelloRepositoryAdapter compile: patched classified: method protocolName.
