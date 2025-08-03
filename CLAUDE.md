# Awesome MCP Clients Tasks

This codebase is a fork of [Awesome MCP Clients](https://github.com/punkpeye/awesome-mcp-clients), which lists Model Context Protocol clients that you can download. Most of the clients are open source, but some are not. 

The goal is to modify the repository so it updates the README file with additional statistics from each GitHub project including open issues and star count. 

The current README.md file at the root of the repository holds all the information, and each project is included in a `<table>` element. The table contains:

- GitHub - The link to the GitHub repository. Blank if no link.
- Website - Marketing website
- License - Open Source license the project uses.
- Type - Unclear but seems to take either "web app", "desktop app", or "IDE extension".
- Platform - What Operating Systems the tool works on
- Pricing - Whether the product is free or subscription-based
- Programming languages - What programming languages the project uses 

## Example Table

Here is an example table: 

<table>
<tr><th align="left">GitHub</th><td>https://github.com/NitroRCr/AIaW</td></tr>
<tr><th align="left">Website</th><td>https://aiaw.app/</td></tr>
<tr><th align="left">License</th><td>BSD 3-Clause</td></tr>
<tr><th align="left">Type</th><td>Web app</td></tr>
<tr><th align="left">Platforms</th><td>Web</td></tr>
<tr><th align="left">Pricing</th><td>Free</td></tr>
<tr><th align="left">Programming Languages</th><td>Vue, TypeScript</td></tr>
</table>

## Task Process

This section will be kept up-to-date with the task you are supposed to be working on. Each task will have its own Git branch. 

Task info:

- branch - `feature/1`

Task process:

1. Create a GitHub workflow called `.github/workflows/gather-stats.yml`
2. Parse the list of projects in the README.md file gathering project links.
  - Look for the tables
  - Extract "GitHub" link. If no link, then do not store the link in the JSON file.
  - Store links in JSON file to use in later steps
3. Request open issues and star count from each GitHub project.
  - Use GitHub tools if possible to keep things simpler.
  - Sort projects by number of stars in descending  order, i.e. projects with highest star count are at the top of the list.
  - Store results in a JSON file to be used in later steps.
4. Rewrite the README adding stars and open issues information.
  - Use sorted list from last step for project order so the highest starred repos are listed first.
  - Move the repos/projects with no GitHub link to bottom of README list.
5. Create pull request to `main` branch with updated README file.

Remember: 
- All of those steps should be included in the GitHub Workflow file. 
- Use bash and unix utilities where you can.
- Step up to simple Python scripts when you need more business logic. 
- Keep things simple instead of over-engineering.

