# AI Lab Notebook

## History and logs of all AI usage throughout the project

| Field | Description |
| --- | --- |
| Task | 1.1 - User Stories |
| AI Tool Used | Claude (Claude.ai), |
| Prompt |I am developing a piece of software that falls under the domain of a student task & study planner. The app should allow them to manage deadlines, study goals, and progress. with two main roles of student and admin. I need a set of 10 functional and 3 non-functional  user stories in the format: As a [role], I want to [action] so that [benefit]. Here are the current areas I have covered in my planning notes: <br>Calendar - deadlines <br>Sign on - different email formats for different layers <br>Study goals page - have a page listing ‘pipelines’ and put them on calendar with the days<br>Individual goals tracking - each goal has milestones the user can input and check off once completed<br>Study groups - Managed by a student who makes study group meetings (which appear on the calendar)<br>Standard student role - Can see deadlines, make goals and join/create study groups<br>Study group admin role - Standard student with control over a study group to create<br>Admin role - Can manage anything on the site and view all study groups. (No registration because it is assumed you are given the details, unless said otherwise)<br>Accessibility - colourblind and/or high contrast theme toggles<br><br>Review each of these and their strength as focus points to write functional requirements around, and translate these, and (make some more) requirements in the given format. Ensure your outputs follow standard software engineering practices and are built with reviews of credible sources such as the ACM and BCM. |
| Raw AI Output | Functional <br><br> As a student, I want to sign in with my university student email address so that I am recognised as a student and taken straight to my own planner. <br> As an admin, I want to create and deactivate user accounts and assign each one a role so that only authorised members of the institution can access the planner, each with the correct permissions.<br> As a student, I want to view my upcoming deadlines on a calendar with month and week views so that I can see what is due and plan my workload ahead of time.<br>As an admin, I want to create, edit and remove deadlines for a cohort of students so that every affected student sees accurate due dates on their calendar without having to add them manually.<br>As a student, I want to receive a reminder at a time I choose before each deadline so that I have enough time to finish my work and do not miss a submission.<br>As a student, I want to create study pipelines on my study goals page and schedule them onto specific calendar days so that I can see my planned study alongside my deadlines and balance my workload.<br>As a student, I want to add milestones to each study goal and tick them off as I complete them so that I can track how close I am to achieving the goal.<br>As a student, I want to create a new study group or join an existing one so that I can study collaboratively with my classmates.<br>As a study group admin, I want to schedule group meetings that appear on every member's calendar so that all members know when and where to meet.<br>As an admin, I want to view all study groups and edit or remove any that breach the institution's acceptable use policy so that the planner remains a safe and appropriate space for students.<br><br> Non-functional <br><br> As a student, I want to switch to a colourblind-friendly or high-contrast theme, with every page meeting WCAG 2.2 Level AA, so that I can read and act on my deadlines and progress regardless of my colour vision or eyesight.<br> As an admin, I want to ensure all personal data is encrypted in transit and at rest, with every request checked against the user's role on the server, so that student information is protected from unauthorised access and handled in line with UK GDPR.<br>As a student, I want to open any page in under 2 seconds on a standard 4G connection, even with 500 students online at once, so that I can check what is due quickly during busy assessment periods. |
| Evaluation | The answers provided were in great depth and correct user stories generally. Claude correctly covered many of the specifications we asked of it correctly, but the answers were not catered exclusively to the project (as we didn't give that information). We changed a few details to reduce the scope a small amount to make a near equally impactful expectation, at much lower effort to fit within the limited timeframe. We also altered the specifics of the return to ensure the user stories fit the exact specifications of the brief and of our vision of the final application. |

| Field | Description |
| --- | --- |
| Task | 2.1 Coding - Troubleshooting |
| AI Tool Used | Claude Code (Claude.ai) |
| Prompt (generic) | I am trying to implement [feature] to [impact of feature] using [specifics of the feature] and upon the application loading [or other execution condition] I am presented with [pasted error message]. I have already tried [details of fix attempts and their outcomes]. Could you read my code for what may be causing this issue WITHOUT changing any code and, using (linked) official documentation where possible, point me to what the potential cause(s) are, and walking me through the processes of how the cause leads to this outcome? |
| Examples of Usage | Firebase authentication troubleshooting why no error codes were returned from attempting to catch incorrect username or password errors. Populating the study goals page with information stored within the local json file. |
| Evaluation | Claude Code made correct assessments of issues and correctly returned correct documentation alongside links to the area of documentation that could be read to address the problem. On some occasions, there were errors that Claude Code did not initially find and correct however they were mostly errors regarding the visual elements of the application. An example of this would be json file data not populating the study goals page correctly, with a longer repeated troubleshooting process required to actually find the cause of the error. |

| Field | Description |
| --- | --- |
| Task | 2.1 Coding - Code line completion |
| AI Tool Used | Github Copilot Autocomplete (VS Code native) |
| Triggering condition | "keep writing code yourself, with help completing code, comments, or tests and making related edits." - [Inline suggestions from GitHub Copilot in VS Code](https://code.visualstudio.com/docs/editing/ai-powered-suggestions) |
| Examples of Usage/raw output | Autocompletion of repetitive task such as adding the .trim() function to every instance of email processing to ensure that no emails have spaces in. This was an initially missed validation check that needed implementing after code completion so it was a repetitive, patterned process that Copilot detected and provided the suggestion to autocomplete for all instances. |
| Evaluation | The inline suggestions were frequently incorrect, as they detected patterns falsely and suggested code that is not correct when applied to every situation. An example of this would be the suggestions to use the .trim() function on all instances of passwords in authentication after I added it to detection of there being no input to the password function. If the function was used outside of this purpose (as suggested) passwords with spaces in would have them removed every time, changing the user input before sending to firebase. |

| Field | Description |
| --- | --- |
| Task | 2.1 coding - Populating Firebase and chats with sample data |
| AI Tool Used | Claude Code (Claude.ai), |
| Prompt | "Can you populate my firebase databases with sample data to demonstrate the functionality of the application create basic data in relevant fields." |
| Raw Output | Claude populated the application with sample data thoroughly, including chats. |
| Evaluation | Data is all relevant and helpful for understanding how the application works with data accounted for. |

| Field | Description |
| --- | --- |
| Task | 2.1 coding - WCAG 2.2 Level A compliance |
| AI Tool Used | Claude Code (Claude.ai), |
| Prompt | "can you go through the entire application and tell me if it is WCAG 2.2 level A compliant on android in simple terms." |
| Sample Raw Output | "The delete bin button has no label. TalkBack just says "Button". The Show Password checkbox has no name. The checkbox and its text are separate, so TalkBack reads "Checkbox, not checked" without saying what it's for. The percentage slider has no name. TalkBack reads the value but not what it measures. The logo image has no label and isn't marked as decorative. Chat messages don't say who sent them. You can only tell by bubble colour and position. The login screen has no title. The calendar can only change month by swiping. There are no previous and next buttons." |
| Evaluation | Through repeated iterations and repeated checks, Claude helped bring the application near perfectly in line with WCAG 2.2 with some remaining issues. The remaining issues were from the user, not Claude. |

| Field | Description |
| --- | --- |
| Task | 2.1 coding - Minor fixes |
| AI Tool Used | Claude Code (Claude.ai), |
| Example Prompt | "Throughout the code, the usage of ID varies in format, sometimes being referred to as Id or ID. Can you thoroughly search throughout and make this a uniform format. Ensure that changes aren't contradictory to firebase." |
| Examples of Usage/Raw Output | Code alterations codebase-wide of small elemental changes. Examples of use were ID notation, and comment formatting. |
| Evaluation | Changes were made with accuracy due to the minimal application scope reducing the risk of false outputs and damage to wider code integrity. |

| Field | Description |
| --- | --- |
| Task | 2.1 coding - Code test generation |
| Prompt | --- |
| Output | --- |
| Evaluation | --- |
