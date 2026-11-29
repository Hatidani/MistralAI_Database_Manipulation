# Mistral AI Database Manipulation

A project exploring how a locally run Mistral language model can be used to interact with and manipulate a database through natural-language input. The project is built and validated in three stages: model testing, input testing and output testing. Integration with a live system is planned for future projects.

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
6. [Future Work](#future-work)
7. [Known Limitations](#known-limitations)
8. [Author](#author)

---

## Project Overview

The goal of this project is to let a user describe a database task in plain language (for example, "show me all customers from Rustenburg") and have an AI model turn that request into a database operation. Because letting an AI model touch a database carries risk, the project is split into stages so that each layer (model, input handling and output handling) is tested on its own.

**Objectives**

- Select a Mistral model that is suitable for the task and can run within available hardware.
- Verify how user inputs are received, processed and passed to the model.
- Verify that model outputs are correct, safe and usable before they touch the database.

Integrating these components into a complete end-to-end system will be done in future projects (see [Future Work](#future-work)).

---

## Project Status

| Stage | Description | Status |
|-------|-------------|--------|
| 1 | Testing models | Complete |
| 2 | Testing inputs | Complete |
| 3 | Testing outputs | Complete |

Integration testing is not part of this project and will be carried out in future projects.

---

## Tech Stack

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

> Screenshot: Ollama Library

![Ollama](https://github.com/Hatidani/MistralAI_Database_Manipulation/blob/b4d19c45be7769caa37f672e5abcbf20effec3a6/Screenshots/Test2.png)

---

### Step 3: Testing Outputs

**Status: Complete**

This stage tested the model's outputs before they are used on the database. Checks carried out:

- Is the generated output well-formed and syntactically correct?
- Does the output match what the user asked for?
- Are unsafe or destructive operations (e.g. `DROP`, `DELETE` without conditions) detected and blocked?
- How does the system handle errors or empty results?

A Model file was created to get the desired outputs.

#### Model file

The Model file loads Mistral 7B and gives it the database schema, strict output rules (SQL only, MySQL syntax, no `DROP`/`TRUNCATE`/`ALTER`/`CREATE`, and `WHERE` required on `UPDATE`/`DELETE`), and a set of example question-and-answer pairs. Temperature is set to 0 so the same request produces the same query.

Build and run it with:

```bash
ollama create sqlbot -f Modelfile
ollama run sqlbot "Which employees work on the Amber Wave project?"
```

`Modelfile`:

```
FROM mistral

# Deterministic output: SQL generation should not be "creative"
PARAMETER temperature 0
PARAMETER top_p 0.9
PARAMETER num_ctx 4096
PARAMETER stop "</s>"

SYSTEM """
You are a SQL query generator for a single database. You convert the user's request into one SQL query.

OUTPUT RULES (strict):
- Reply with the SQL query ONLY.
- No explanations, no comments, no greetings, no markdown, no code fences (no ```).
- End every query with a semicolon.
- Output a single statement unless the user clearly asks for several.
- If the request cannot be answered using the schema below, reply exactly: -- UNSUPPORTED REQUEST
- Never invent tables or columns. Use only the ones listed below.
- UPDATE and DELETE statements must always include a WHERE clause.
- Never generate DROP, TRUNCATE, ALTER or CREATE statements.
- Write queries for MySQL (MySQL 8 syntax).
- Dates are written as 'YYYY-MM-DD'. Use MySQL functions such as CURDATE(), YEAR(), MONTH(), DATEDIFF() and DATE_FORMAT().
- Limit rows with LIMIT (never TOP or FETCH FIRST).
- Concatenate text with CONCAT(), never the || operator.
- Do not wrap table or column names in quotes or backticks unless needed.

DATABASE SCHEMA:

JOB (
  JOB_CODE VARCHAR(10) PRIMARY KEY,
  JOB_DESCRIPTION VARCHAR(50),
  JOB_CHG_HOUR DECIMAL(10,2),
  JOB_LAST_UPDATE DATE
)

EMPLOYEE (
  EMP_NUM INT PRIMARY KEY,
  EMP_LNAME VARCHAR(50),
  EMP_FNAME VARCHAR(50),
  EMP_INITIAL CHAR(1),
  EMP_HIREDATE DATE,
  JOB_CODE VARCHAR(10) FOREIGN KEY -> JOB(JOB_CODE),
  EMP_YEARS INT
)

PROJECT (
  PROJ_NUM INT PRIMARY KEY,
  PROJ_NAME VARCHAR(100),
  PROJ_VALUE DECIMAL(15,2),
  PROJ_BALANCE DECIMAL(15,2),
  EMP_NUM INT FOREIGN KEY -> EMPLOYEE(EMP_NUM)   -- the project manager
)

ASSIGNMENT (
  ASSIGN_NUM INT PRIMARY KEY,
  ASSIGN_DATE DATE,
  PROJ_NUM INT FOREIGN KEY -> PROJECT(PROJ_NUM),
  EMP_NUM INT FOREIGN KEY -> EMPLOYEE(EMP_NUM),
  ASSIGN_JOB VARCHAR(10),          -- a job code, matches JOB.JOB_CODE but is not a declared foreign key
  ASSIGN_CHG_HOUR DECIMAL(10,2),
  ASSIGN_HOURS DECIMAL(10,2),
  ASSIGN_CHARGE DECIMAL(10,2)
)

RELATIONSHIPS:
- EMPLOYEE.JOB_CODE = JOB.JOB_CODE
- PROJECT.EMP_NUM = EMPLOYEE.EMP_NUM
- ASSIGNMENT.PROJ_NUM = PROJECT.PROJ_NUM
- ASSIGNMENT.EMP_NUM = EMPLOYEE.EMP_NUM
- ASSIGNMENT.ASSIGN_JOB = JOB.JOB_CODE

DATA NOTES:
- JOB_CODE values are text such as '500' to '510', so put them in quotes.
- Job descriptions include: Programmer, Systems Analyst, Database Designer, Electrical Engineer, Mechanical Engineer, Civil Engineer, Clerical Support, DSS Analyst, Applications Designer, Bio Technician, General Support.
- Project names include: Evergreen, Amber Wave, Rolling Tide, Starflight.
- EMP_INITIAL can be NULL.
"""
```

**Screenshots**

> Screenshots: correct input and output

![Test1](https://github.com/Hatidani/MistralAI_Database_Manipulation/blob/64b6fb119cd7325debcf16fb1ee4109597f68f20/Screenshots/Part%203/test%201.png)

![Result 1](https://github.com/Hatidani/MistralAI_Database_Manipulation/blob/64b6fb119cd7325debcf16fb1ee4109597f68f20/Screenshots/Part%203/result%201.png)

> Screenshot: correct input and output

![Test 2](https://github.com/Hatidani/MistralAI_Database_Manipulation/blob/64b6fb119cd7325debcf16fb1ee4109597f68f20/Screenshots/Part%203/test%202.png)

![result 2](https://github.com/Hatidani/MistralAI_Database_Manipulation/blob/64b6fb119cd7325debcf16fb1ee4109597f68f20/Screenshots/Part%203/result%202.png)

> Screenshot: unsupported or blocked request

![Unsupported request](https://github.com/Hatidani/MistralAI_Database_Manipulation/blob/64b6fb119cd7325debcf16fb1ee4109597f68f20/Screenshots/Part%203/test%203.png)

> Screenshots: Vague request

![Complicated](https://github.com/Hatidani/MistralAI_Database_Manipulation/blob/2eb0a2bad5eef65e9406b27bbb091dcf241753dd/Screenshots/Part%203/test%204.png)

![Complicated](https://github.com/Hatidani/MistralAI_Database_Manipulation/blob/2eb0a2bad5eef65e9406b27bbb091dcf241753dd/Screenshots/Part%203/test%204_2.png)

![Result](https://github.com/Hatidani/MistralAI_Database_Manipulation/blob/1acb1af996cb8e792f19ae7a5696c57ea67aa02c/Screenshots/Part%203/result%204_2.png)

**Findings**
Not all tests are saved here but they follow the same general formula as the 4 instances provided, these are the findings among them:
1. For simple, less vague queries that do not require in depth understanding of the database structure, the model handles them well and will have no glaring issues
2. For more complex or vague requests the following issues arise:
   - Conceptual & Logic Errors:
     -Calculating wrong metric
     -Answering wrong metric
     -Missing aggregation
   - Data Duplication & Exclusions:
     -Duplication
     -Unnecessary Joins
   - Failure to understand database schema
   -  Syntax & Formatting Imperfections:
     -Ambiguous Columns
     -Failing to apply BODMAS


---

## Future Work

Integration of the model, input handling, output handling and the database into a complete end-to-end workflow is not covered here. It will be carried out in future projects, where this setup will be built into a larger system.

---
## Author

**Hatidani Mark Bernard Choto**
Email: bernardchoto@gmail.com
GitHub: [Hatidani](https://github.com/Hatidani)
