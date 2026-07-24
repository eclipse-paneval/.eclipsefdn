local orgs = import 'vendor/otterdog-defaults/otterdog-defaults.libsonnet';

orgs.newOrg('technology.paneval', 'eclipse-paneval') {
  settings+: {   
    name: "Eclipse PanEval project",
  },
  _repositories+:: [
    orgs.newRepo('website') {
      description: "PanEval project website",
    },
    orgs.newRepo('paneval') {
      description: "Eclipse PanEval",
    },
    orgs.newRepo('paneval-platform') {
      description: "Eclipse PanEval evaluation platform (web UI & services)",
    },
  ],
} + {
  # snippet added due to 'https://github.com/eclipsefdn/otterdog-configs/blob/main/blueprints/add-dot-github-repo.yml'
  _repositories+:: [
    orgs.newRepo('.github')
  ],
}