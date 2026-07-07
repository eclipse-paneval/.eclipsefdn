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
}
