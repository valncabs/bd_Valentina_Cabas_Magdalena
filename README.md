### Repository Link: https://github.com/valncabs/bd_Valentina_Cabas_Magdalena.git
### Recording Path: /home/Cohorte5/Vídeos/Grabaciones de la pantalla/ | /home/Cohorte5/Vídeos/Grabaciones de la pantalla/
### Full Name: Valentina Rey Cabas Miranda
### Clan: Magdalena

## Project Description
Company dedicated to the marketing and distribution of industrial supplies nationwide.
Currently, the company manages information on purchases, inventory, suppliers, and merchandise movements using a single Excel file maintained by different departments.

## Database Engine Used

- Postgres (pgAdmin)

## Explanation of Normalization Process
First Normal Form (1NF) - It was verified that all attributes contain atomic values ​​(to achieve this, a "zone" entity was created to separate them using the warehouse name). Additionally, the main entities were identified to separate the information according to the business concept they represent.

Second Normal Form (2NF) - Partial dependencies were eliminated by dividing the information into independent entities.

Third Normal Form (3NF) - Transitive dependencies were eliminated through the use of primary and foreign keys. Operations were stored in independent tables, avoiding redundancies and guaranteeing referential integrity.

## Database structure and Entity Relationship Model.
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/05d05616-ef79-4010-915e-361cab6ffa6f" />


## Instructions to create the database.
First, the different possible entities were evaluated, then the three normal forms were applied and their attributes and relationships were identified.

## Instructions to load data.
Write queries of 3 to 3 records per table (whenever necessary).

## Explanation of each SQL query.

I created my tables and assigned my primary key and their respective foreign keys where necessary. In the other queries, it was the assignment of fields within the columns, and then the 6 queries that were sent to be carried out within the test document, which were: to know the current stock of each product to plan future purchases, to know the movements made in each warehouse and the products involved, to identify how much has been purchased from each supplier, to know which warehouses have the most activity, which product generates the highest turnover within the organization, and the economic value of the inventory distributed in each warehouse.
