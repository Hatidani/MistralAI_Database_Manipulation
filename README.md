# Mistral AI Database Manipulation

A project exploring how a locally run Mistral language model can be used to interact with and manipulate a database through natural-language input. The project is built and validated in four stages: model testing, input testing, output testing, and full integration testing.

---

## Table of Contents

1. [Project Overview](#project-overview)
2. [Project Status](#project-status)
3. [Tech Stack](#tech-stack)
4. [Getting Started](#getting-started)
5. [Project Stages](#project-stages)
   - [Step 1: Testing Models](#step-1-testing-models)
   - [Step 2: Testing Inputs](#step-2-testing-inputs)
   - [Step 3: Testing Outputs](#step-3-testing-outputs)
   - [Step 4: Integration Testing](#step-4-integration-testing)
6. [Repository Structure](#repository-structure)
7. [Known Limitations](#known-limitations)
8. [Author](#author)

---

## Project Overview

The goal of this project is to let a user describe a database task in plain language (for example, "show me all customers from Rustenburg") and have an AI model turn that request into a database operation. Because letting an AI model touch a database carries risk, the project is split into stages so that each layer (model, input handling, output handling, and the final combined system) is tested on its own before being connected together.

**Objectives**

- Select a Mistral model that is suitable for the task and can run within available hardware.
- Verify how user inputs are received, processed and passed to the model.
- Verify that model outputs are correct, safe and usable before they touch the database.
- Integrate all components and test the complete workflow end to end.

---

## Project Status

| Stage | Description | Status |
|-------|-------------|--------|
| 1 | Testing models | Complete |
| 2 | Testing inputs | Complete |
| 3 | Testing outputs | Not started |
| 4 | Integration testing | Not started |

---

## Tech Stack

> Update this list to match what you actually used.

- **Model:** Mistral 7B
- **Language:** Python
- **Database:** MySql
- **Model runtime:** Ollama

---

## Getting Started

### Prerequisites

- Python 3.12
- Ollama installed
- MySql installed or available
- Enough RAM/VRAM to run Mistral 7B (8-16GB RAM or 4-8GB VRAM and 5GB disk space)
- My system: 32GB RAM 4GB VRAM

## Project Stages

### Step 1: Testing Models

**Status: Complete**

The first stage was to evaluate which model to use. After testing, **Mistral 7B** was chosen.

**Why Mistral 7B?**

-After research because of its open-weight models, such as the compact Ministral 3 family and Mistral Small 4, deliver high accuracy in SQL generation and structured JSON formatting while remaining small enough to run smoothly on local consumer hardware. Keeping the model on your own machine ensures sensitive schemas and customer records never leave your environment, removes per-token API costs for high-volume batch operations, and provides fast, offline query generation with low latency.

**Screenshots**
![Model Installation and test run](https://github.com/Hatidani/MistralAI_Database_Manipulation/blob/b4d19c45be7769caa37f672e5abcbf20effec3a6/Screenshots/Model%20installation.png)


### Step 2: Testing Inputs

**Status: Complete**

This stage tested how inputs are received and executed by the system: how a user's request is captured, formatted into a prompt, and passed to Mistral 7B.

**What was tested**

1. Testing how passing inputs to model via ollama https with different libraries, namely Requests and Ollama, will deal with outputs and in which case I can use either

**Findings**

- Streaming inputs using requests library allows for more user feedback as it streams inputs as they come in, but has a higher coding complexity, which may allow for more flexibility
- Ollama library seems more viable for instances with no immediate user feedback for less code complexity
- Model file structuring must be modified until the output comes out as needed for following step.

**Screenshots**

> Screenshot: Requests Library

![Requests](https://github.com/Hatidani/MistralAI_Database_Manipulation/blob/b4d19c45be7769caa37f672e5abcbf20effec3a6/Screenshots/test1.png)

> Screenshot: 

![Ollama](https://github.com/Hatidani/MistralAI_Database_Manipulation/blob/b4d19c45be7769caa37f672e5abcbf20effec3a6/Screenshots/Test2.png)

---

### Step 3: Testing Outputs

**Status: Not started**

This stage will test the model's outputs before they are used on the database. Planned checks:

- A Model file was created to get the desired outputs
- Is the generated output well-formed and syntactically correct?
- Does the output match what the user asked for?
- Are unsafe or destructive operations (e.g. `DROP`, `DELETE` without conditions) detected and blocked?
- How does the system handle errors or empty results?

1. **Model file**
  

**Screenshots**

> 📸 _Screenshot: correct input and input and output

<!-- ![Correct input and output]() -->

> 📸 _Screenshot: correct input and input and output

<!-- ![Correct input and output]() -->

> 📸 _Screenshot: 

<!-- ![Invalid input](screenshots/step2-invalid-input.png) -->
---

### Step 4: Integration Testing

**Status: Not started**

This final stage will connect the model, input handling, output handling and the database, then test the full workflow from a user's request to the final database result. Planned checks:

- End-to-end flow works for common requests.
- Database changes are correct and reversible where needed.
- Errors at any stage are handled gracefully.
- Performance is acceptable (response time, resource use).

**Screenshots**

> 📸 _Screenshot: full workflow, request to database result_

<!-- ![End-to-end test](screenshots/step4-end-to-end.png) -->

> 📸 _Screenshot: database before and after a test_

<!-- ![Database before and after](screenshots/step4-database-state.png) -->

---

## Known Limitations

- Only Mistral 7B has been tested so far.
- Output testing and integration testing are still to be completed.
- Robust testing not yet done


## Author

**Hatidani Mark Bernard Choto**
Email: bernardchoto@gmail.com
GitHub: [Hatidani](https://github.com/Hatidani)
