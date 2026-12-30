# When Muggle Test can't reach your site

Check the scheme, host and port in your project's URL. The cloud browser needs a publicly reachable address. If the page only opens on your computer, private network or VPN, use the local browser. You can keep the site private.

## Test on Your Own Machine

[Choose your coding agent](getting-started/mcp-quickstart.md) and install Muggle Works on a computer that can open the app. Replace the address and heading with yours.

> Use Muggle to open http://localhost:3000 and confirm that the heading “Welcome” is visible. Show the result and the screenshot. Leave the code unchanged.

Compare the screenshot with the heading you expected. If the browser cannot connect, confirm the app is running and that the address opens on the same computer.

## Change Your Project's Address

If the app also has a public staging or preview URL, check which tests will move before saving. A case under the old address keeps its path, so `http://localhost:3000/checkout` becomes `https://staging.example.com/checkout`. Tests aimed at a different site keep their target.

1. Sign in and open [Projects](https://muggle-ai.com/muggleTestV0/dashboard/projects). Select the project name.

   ![List of saved projects](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/troubleshooting/images/site-not-reachable/projects-list.jpg)

2. Select **Project Details** in the header.

   ![Project Details next to the project name](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/troubleshooting/images/site-not-reachable/project-details-button.jpg)

3. Under **Project Information**, enter the public address in **Project URL**.

   ![Project URL field](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/troubleshooting/images/site-not-reachable/project-url-field.jpg)

4. Select **Save**. Reopen **Project Details** and check the new address.

   ![Saved project address](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/troubleshooting/images/site-not-reachable/project-url-saved.jpg)

If the site requires sign-in, [set up a test account](how-to/project-login-method.md). [Run one case](getting-started/quickstart-running-tests.md) and check that the first screenshot shows the intended site.

## Getting More Help

Use in-app chat or email **support@muggle-ai.com** with your project ID and the address you tried. Remove private query parameters and credentials first.
