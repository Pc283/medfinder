\# MedFinder: Medicine Search and Pharmacy Price Comparison



MedFinder is a Java web application that allows users to search for medicines and compare their prices across different pharmacies. Pharmacy owners can manage their medicine inventory, update store information, and compare their prices with those of other pharmacies.



\## Features



\- \*\*Medicine Search:\*\* Search for medicines with live AJAX suggestions without reloading the page.

\- \*\*Medicine Details:\*\* View medicine information and find pharmacies stocking it, along with their prices, addresses, and contact details.

\- \*\*Pharmacy Dashboard:\*\* Pharmacy owners can add, edit, and delete medicines, update their store profiles, and change their passwords.

\- \*\*Competition Analysis:\*\* Compare the prices of medicines across pharmacies and identify whether other stores offer cheaper, equal, or higher prices.

\- \*\*Admin Dashboard:\*\* Administrators can manage pharmacy records and administrator accounts.



\## Tech Stack



\- \*\*Backend:\*\* Java 17, JSP, JDBC

\- \*\*Frontend:\*\* HTML, CSS, JavaScript, Bootstrap 5

\- \*\*Database:\*\* MySQL 8

\- \*\*Build Tool:\*\* Apache Maven

\- \*\*Server:\*\* Apache Tomcat 11



\## Project Structure



```text

MedFinder/

├── database/

│   └── schema.sql

├── screenshots/

│   ├── search.png

│   ├── details.png

│   └── competition.png

├── src/

│   └── main/

│       ├── java/

│       └── webapp/

│           ├── admin/

│           ├── medical/

│           └── JSP pages

├── pom.xml

├── README.md

└── .gitignore

```



\## Screenshots



\### Medicine Search

!\[Medicine search](screenshots/search.png)



\### Medicine Details and Pharmacy Prices

!\[Medicine details](screenshots/details.png)



\### Pharmacy Competition Analysis

!\[Competition analysis](screenshots/competition.png)



\## Installation and Setup



\### Prerequisites



\- JDK 17

\- Apache Maven

\- MySQL 8

\- Apache Tomcat 11

\- Git



\### 1. Clone the repository



```bash

git clone https://github.com/Pc283/medfinder.git

cd medfinder

```



\### 2. Create the database



Run the database schema file using MySQL:



```bash

mysql -u root -p < database/schema.sql

```



This creates the `medfinder` database, its required tables, and the medicine-pharmacy view.



\*\*Note:\*\* The repository currently includes the database schema, not the local database records. You will need to register accounts and add records to use the application with your own database.



\### 3. Configure database credentials



MedFinder reads database settings from environment variables.



| Variable | Default value |

|---|---|

| `DB\_URL` | `jdbc:mysql://localhost:3306/medfinder` |

| `DB\_USER` | `root` |

| `DB\_PASSWORD` | Empty |



Set these variables according to your local MySQL configuration. For example, on Windows:



```cmd

setx DB\_USER "root"

setx DB\_PASSWORD "your\_mysql\_password"

```



If you use a different database URL, configure `DB\_URL` as well.



Restart your terminal or IDE after setting the environment variables.



\### 4. Build the project



Run:



```bash

mvn clean package

```



Maven builds the deployable WAR file inside the `target/` directory.



\### 5. Deploy to Tomcat



Copy the generated WAR file from `target/` into Tomcat's `webapps/` directory and start the Tomcat server.



Open the application using the context path assigned to the deployed WAR.



\## Limitations and Future Improvements



\- The application uses a local MySQL database and is not connected to real-time pharmacy inventories.

\- Passwords are currently stored in plain text; password hashing should be implemented before production use.

\- Database operations are handled through model classes called directly from JSP pages. A separate controller layer would improve the architecture.

\- A new database connection is opened for each request; connection pooling could improve performance.

\- Automated unit and integration tests have not yet been implemented.



\## Future Scope



\- Secure password storage and authentication improvements.

\- Integration with real pharmacy inventory systems.

\- Improved application architecture using a dedicated controller layer.

\- Automated testing and performance improvements.

