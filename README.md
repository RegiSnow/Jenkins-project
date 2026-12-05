# Goodlive Regius Snow | DevOps Portfolio

**Goodlive Regius Snow** is a DevOps engineer focused on cloud infrastructure, CI/CD, containers, and automation. This portfolio gives hiring teams a quick view of that focus, a working project to inspect, and a direct way to start a conversation.

> I help teams make software delivery more dependable by building clear, repeatable paths from code to production.

## Candidate snapshot

| | |
| --- | --- |
| **Candidate** | Goodlive Regius Snow |
| **Professional focus** | DevOps engineering, cloud infrastructure, and delivery automation |
| **Areas of interest** | CI/CD, AWS and Linux infrastructure, containers, and infrastructure as code |
| **Availability** | Open to opportunities |
| **Contact** | [hello@goodlivesnow.dev](mailto:hello@goodlivesnow.dev) |

## Why consider Goodlive

- **Delivery minded:** Interested in reducing friction between development and operations so teams can release with confidence.
- **Automation focused:** Values repeatable workflows, versioned infrastructure, and removing avoidable manual work.
- **Reliability conscious:** Thinks about visibility, recovery, and maintainability as part of the design.
- **Clear communicator:** Aims to make infrastructure understandable to the whole team, not only the person who built it.
- **Hands on:** This repository includes the portfolio app and a Jenkins pipeline that packages its deployable files as a fingerprinted build artifact.

## Skills and areas of focus

These are the tools and disciplines Goodlive is building and applying experience in. The portfolio demonstrates the web app and Jenkins packaging workflow; use a conversation or interview to explore depth in the other areas.

- **Cloud and systems:** AWS, Linux, networking
- **Delivery and collaboration:** Jenkins, Git, CI/CD
- **Containers:** Docker, Kubernetes
- **Infrastructure automation:** Terraform, GitOps, infrastructure as code
- **Web app in this repository:** HTML, CSS, JavaScript, service workers, and installable web app features

## Featured project: installable DevOps portfolio

This repository is a responsive portfolio web app designed to present Goodlive’s engineering focus to hiring teams.

- Responsive portfolio pages with mobile navigation
- Installable Progressive Web App support on compatible browsers
- Offline app shell using a service worker
- Jenkins pipeline to archive the site files and record artifact fingerprints
- No application framework or build-time dependency is required

### Technology

HTML · CSS · JavaScript · Jenkins · Progressive Web App

## How to review or run the app

The service worker requires a local web server (or an HTTPS deployment); opening `index.html` directly as a `file://` URL will not enable install or offline features.

```bash
python3 -m http.server 8000
```

Then visit [http://localhost:8000](http://localhost:8000). The install option appears when the browser supports installation and considers the app eligible.

## Hiring conversation

Goodlive is open to discussing DevOps opportunities involving cloud infrastructure, CI/CD, automation, containers, and reliable software delivery. To discuss a role, team needs, or an interview, email [hello@goodlivesnow.dev](mailto:hello@goodlivesnow.dev) with the role title and next steps.

## Repository contents

| File | Purpose |
| --- | --- |
| `index.html` | Portfolio app content and page structure |
| `styles.css` | Responsive visual design |
| `script.js` | Mobile navigation and app installation behavior |
| `manifest.webmanifest` | Installable app metadata |
| `sw.js` | Offline app shell and cache lifecycle |
| `app-icon.svg` | App icon |
| `Jenkinsfile` | Jenkins pipeline that archives the app files |

## Delivery

The Jenkins pipeline uses the default source checkout and archives `index.html`, `styles.css`, `script.js`, `manifest.webmanifest`, `sw.js`, and `app-icon.svg` with fingerprinting enabled. Configure a Jenkins job for this repository and run the pipeline to retain a versioned app artifact.
