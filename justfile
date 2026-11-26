
update-date:
	sed -i "s/^\(\s*current_date:\s*\).*/\1'$$(date +%Y-%m-%d)'/" Glenn_Louedec_CV.yaml

build: update-date
	uv run rendercv render Glenn_Louedec_CV.yaml -pdf glenn_louedec.pdf

build-all: update-date
  uv run rendercv render Glenn_Louedec_CV.yaml -o rendercv_output

watch: update-date
	uv run rendercv render Glenn_Louedec_CV.yaml --watch

