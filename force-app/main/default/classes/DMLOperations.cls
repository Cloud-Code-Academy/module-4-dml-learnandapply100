/**
 * The DMLOperations class serves as a deep dive into Data Manipulation Language (DML) in Apex.
 * It covers fundamental DML operations such as insert, update, upsert, and delete.
 *
 * This class introduces developers to the concept of manipulating Salesforce records in Apex.
 * It discusses how to use DML operations to create, update, and delete records.
 * This class uses standard Salesforce objects like Account, Contact, and Opportunity for demonstration.
 *
 * Topics covered in this class include:
 * - Understanding how to use insert DML operation to create records in Salesforce.
 * - Understanding how to use update and upsert DML operations to update existing records in Salesforce.
 * - Understanding how to use delete DML operation to remove records from Salesforce.
 *
 * Users of this class can expect to gain a strong understanding of DML operations in Apex and
 * be prepared for more advanced topics in Salesforce development.
 *
 * The methods within this class serve as practical examples of different DML operations,
 * allowing developers to learn through practice and examples.
 *
 * @author Neha Mansinghka
 */


public with sharing class DMLOperations {

    /**
     * Question 1
     * Create a new Account object and inserts it into the database.
     * The Account will have a random name for uniqueness.
     * @return The Id of the newly created Account.
     */
    public static Id insertNewAccount() {
        // Creating a new Account instance
        Account acc = new Account();

        //Using a random number to keep the Account Name unique
        acc.Name = 'CCAHWAccount ' + String.valueOf(Math.random());
        
        // Inserting the Account into the database
        insert as user acc;

        // Returning the Id of the newly created Account
        return acc.Id;
    }

    /**
     * Question 2
     * Create a new Account with the specified name and industry provided.
     * @param name The name of the account to be created.
     * @param industry The industry of the account to be created.
     */
    public static void createAccount(String name, String industry) {
        // Creating a new Account and setting the fields inline
        Account newAcc = new Account(Name = name, Industry = industry);

        insert as user newAcc;
    }

    
    /**
     * Question 3
     * Create a new Contact and link it to the Account id provided then inserts it into the database.
     * @param accountId The Id of the Account to link the Contact to.
     * @return The Id of the newly created Contact.
     */
    public static Id insertNewContact(Id accountId) {
        // Creating a new Contact instance
        Contact newContact = new Contact();

        // Setting some fields on the Contact
        newContact.FirstName = 'Test';
        newContact.LastName = 'Contact';
        newContact.Email = 'testcontact@example.com';
        newContact.Phone = '555-123-4567';
        // Setting the AccountId field to the given accountId
        newContact.AccountId = accountId;

        // Inserting the Contact into the database
        insert as user newContact;

        // Returning the Id of the newly created Contact
        return newContact.Id;
    }

    /**
     * Question 4
     * Update the last name of a Contact in the database.
     * Resource: https://developer.salesforce.com/docs/atlas.en-us.soql_sosl.meta/soql_sosl/sforce_api_calls_soql.htm
     * @param contactId The Id of the Contact to update.
     * @param newLastName The new last name for the Contact.
     */
    public static void updateContactLastName(Id contactId, String newLastName) {
        //try {
        // Retrieving the Contact from the database
        Contact contactToUpdate = [SELECT Id FROM Contact WHERE Id = :contactId WITH USER_MODE];

        // Updating the Contact's last name
        contactToUpdate.LastName = newLastName;

        // Updating the Contact in the database
        update as user contactToUpdate;

        //} catch (QueryException qe) {
        // Thrown if the SOQL query returns zero rows (no Contact found for the given Id)
        // or more than one row (shouldn't happen when querying by Id)
            //System.debug('Failed to retrieve the Contact with Id: ' + contactId + '. Error: ' + qe.getMessage());

        //} catch (DmlException de) {
        // Thrown if the update DML operation fails
            //System.debug('Failed to update Contact with Id: ' + contactId + '. Error: ' + de.getMessage());

        //} catch (Exception e) {
        // Catch all for any other unexpected exception
            //System.debug('Unexpected error updating Contact with Id: ' + contactId + '. Error: ' + e.getMessage());
        //}
    }

    /**
     * Question 5
     * Update the stage of an Opportunity in the database.
     * Resource: https://developer.salesforce.com/docs/atlas.en-us.soql_sosl.meta/soql_sosl/sforce_api_calls_soql.htm
     * @param oppId The Id of the Opportunity to update.
     * @param newStage The new stage for the Opportunity.
     */
    public static void updateOpportunityStage(Id oppId, String newStage) {
         //try {
        // Retrieving the Opportunity from the database
            Opportunity oppToUpdate = [SELECT Id FROM Opportunity WHERE Id = :oppId WITH USER_MODE];

        // Updating the Opportunity stage
            oppToUpdate.StageName = newStage;

        // Updating the Opportunity in the database
            update as user oppToUpdate;

        //} catch (QueryException qe) {
        // Thrown if the SOQL query returns zero rows (no Opportunity found for the given Id)
        // or more than one row (shouldn't happen when querying by Id)
            //System.debug('Failed to retrieve the Opportunity with Id: ' + oppId + '. Error: ' + qe.getMessage());

        //} catch (DmlException de) {
        // Thrown if the update DML operation fails
            //System.debug('Failed to update Opportunity with Id: ' + oppId + '. Error: ' + de.getMessage());

        //} catch (Exception e) {
        // Catch all for any other unexpected exception
            //System.debug('Unexpected error updating Opportunity with Id: ' + oppId + '. Error: ' + e.getMessage());
        //}
    }

    /**
     * Question 6
     * Update the Account's Name and Industry given an Account Id.
     * Resource: https://developer.salesforce.com/docs/atlas.en-us.soql_sosl.meta/soql_sosl/sforce_api_calls_soql.htm
     * @param accountId The Id of the account to be updated.
     * @param newName The new name for the account.
     * @param newIndustry The new industry for the account.
     */
    public static void updateAccountFields(Id accountId, String newName, String newIndustry) {
        //try {
        // Retrieving the Account from the database
            Account accToUpdate = [SELECT Id FROM Account WHERE Id = :accountId WITH USER_MODE];

        // Updating the Account Name and Industry
            accToUpdate.Name = newName;
            accToUpdate.Industry = newIndustry;

        // Updating the Account in the database
            update as user accToUpdate;

        //} catch (QueryException qe) {
        // Thrown if the SOQL query returns zero rows (no Account found for the given Id)
        // or more than one row (shouldn't happen when querying by Id)
            //System.debug('Failed to retrieve the Account with Id: ' + accountId + '. Error: ' + qe.getMessage());

        //} catch (DmlException de) {
        // Thrown if the update DML operation fails
            //System.debug('Failed to update Account with Id: ' + accountId + '. Error: ' + de.getMessage());

        //} catch (Exception e) {
        // Catch all for any other unexpected exception
            //System.debug('Unexpected error updating Account with Id: ' + accountId + '. Error: ' + e.getMessage());
        //}
    }


    /**
     * Question 7
     * Create or updates an Opportunities
     * The Opportunity's Stage is set to Qualification.
     * The Opportunity's Close Date is set to 3 months from today.
     * The Opportunity's Amount is set to 50000.
     * @param list of Opportunities to be changed then upserted.
     */
    public static void upsertOpportunityList(List<Opportunity> opportunities) {
        //try {
        // Looping through each Opportunity in the list
            for (Opportunity opp : opportunities) {
            // Updating the Opportunity fields
                opp.StageName = 'Qualification';
            // Setting the Opportunity's Close Date to 3 months from today
                opp.CloseDate = Date.today().addMonths(3);
                opp.Amount = 50000;
            }   

        // Upserting the opportunities List so that records are either updated or created
            upsert as user opportunities;

        //} catch (DmlException de) {
        // Thrown if the upsert operation fails for one or more records
        // (e.g., invalid picklist value, missing required field like Opportunity Name,
        // or a validation rule/trigger error)
            //System.debug('Failed to upsert Opportunities. Error: ' + de.getMessage());

        //} catch (Exception e) {
        // Catch-all for any other unexpected exception
            //System.debug('Unexpected error upserting Opportunities. Error: ' + e.getMessage());
        //}
    }

    /**
     * Question 8
     * Insert or update opportunities from list of names.
     * Associate the Opportunities with account that has the name accountName.
     * There should be an Opportunity for each name provided in the list.
     * HINT: The account may or may not exists in the database but is required for opportunity creation. Consider how upsert operation can help with this.
     * HINT: There should not be duplicate opportunites based on the name
     * @param accountName The name of the Account.
     * @param oppNames The list of Opportunity names.
     */
    public static void upsertOpportunities(String accountName, List<String> oppNames) {
        Account acc;
        //try{
            // Checking if Account with the given name exists, if not then it is created
            List<Account> existingAccounts = [SELECT Id, Name FROM Account WHERE Name = :accountName WITH USER_MODE LIMIT 1];
       
                if (!existingAccounts.isEmpty()) {
                // Account already exists
                    acc = existingAccounts[0];
                } else {
                // Account doesn't exist yet, creating a new one (without inserting yet)
                    acc = new Account(Name = accountName);
                }

            // Upserting the Account
            upsert as user acc;
        //} catch (Exception e) {
        //System.debug('Failed to find or create Account: ' + e.getMessage());
        //return;
        //}

        // Finding existing Opportunities associated to this Account that match the given names
        // and adding them to a Map
        Map<String, Opportunity> existingOppsByName = new Map<String, Opportunity>();
        //try{
            for (Opportunity existingOpp : [
                SELECT Id, Name
                FROM Opportunity
                WHERE AccountId = :acc.Id AND Name IN :oppNames
                WITH USER_MODE
            ]) {
                existingOppsByName.put(existingOpp.Name, existingOpp);
            }

            // Building the list of Opportunities to upsert
            List<Opportunity> oppsToUpsert = new List<Opportunity>();

            // Looping through each Opportunity name
            for (String oppName : oppNames) {
                Opportunity opp;

                if (existingOppsByName.containsKey(oppName)) {
                    // Opportunity with this name already exists under this Account
                    opp = existingOppsByName.get(oppName);
                } else {
                    // Creating a new Opportunity with the given name and associating it to the given Account
                    opp = new Opportunity();
                    opp.Name = oppName;
                    opp.StageName = 'Prospecting';
                    opp.CloseDate = Date.today().addMonths(1);
                }
                // Associating the existing or new Opportunity with the given Account
                opp.AccountId = acc.Id;

                // Adding the Opportunity to the upsert list
                oppsToUpsert.add(opp);

            }

            // Upserting the opportunities List so that records are either updated or created
            upsert as user oppsToUpsert;
        //} catch (Exception e){
            //System.debug('Failed to upsert Opportunities: ' + e.getMessage());
        //}
    }
    
    /**
     * Question 9
	 * Upserts an Account with the specified name.
	 * If an Account with the given name already exists, update the description to "Updated Account".
	 * If no such Account exists, it creates a new one and sets the description to "New Account".
	 * @param accountName The name of the Account to be upserted.
	 * @return The Account that was upserted.
	 */
	public static Account upsertAccount(String accountName) {
        Account acc;
        //try{
		    // Querying for the Account
		    List<Account> accountsList = [SELECT Id FROM Account WHERE Name = :accountName WITH USER_MODE LIMIT 1];

		    // if Account with same name exists, updating the description for the existing Account
            if(!accountsList.isEmpty()){
                    acc = accountsList[0];
                    acc.Description = 'Updated Account';
            } else {
                // else creating a new Account
                acc = new Account();
                acc.Name = accountName;
                acc.Description = 'New Account';
            }

            upsert as user acc;
		    return acc;
        //} catch (QueryException qe){
            //System.debug('Error while querying Accounts: ' + qe.getMessage());
            //return null;
        //} catch (DmlException de){
            //System.debug('Error while upserting Account: ' + de.getMessage());
            //return null;
        //} catch (Exception e){
            //System.debug('Error while finding and upserting Account: ' + e.getMessage());
            //return null;
        //}
	}

    /**
     * Question 10
	 * Manage the association between Contacts and Accounts
	 * Ensure that for each Contact in the provided list, there is a corresponding Account Name that matches the Contact's last name.
	 * If such an Account does not exist, the method creates it; if it does, the method ensures the Contact is associated with it. (Hint: use previous upsertAccount method - this may cause bad practices but for learning purposes it's okay.)
     * Example Contact.LastName = 'Doe' Link to Account.Name = 'Doe' 
     * Example Contact.LastName = 'Jane' Link to Account.Name = 'Jane'
	 * @param contactsToUpsert List of Contacts to be upserted and linked to accounts.
	 */
	public static void upsertAccountsWithContacts(List<Contact> contactsToUpsert) {
        //List<Contact> contactsNeedingUpsert = new List<Contact>();
        // Collecting unique last names up front — avoids calling upsertAccount()
        // more times than necessary
        Set<String> uniqueLastNames = new Set<String>();
        for (Contact con : contactsToUpsert) {
            if (String.isNotBlank(con.LastName)) {
                uniqueLastNames.add(con.LastName);
            }
        }

        //Calling the existing upsertAccount() method once per unique name, building a lookup map of
        //contact last name and account
        Map<String, Account> accountsByName = new Map<String, Account>();
        for (String lastName : uniqueLastNames) {
            Account acc = upsertAccount(lastName);
            if (acc != null) {
                accountsByName.put(lastName, acc);
            }
        }

        //Getting all the unique Contact Ids to find existing contact account links
        //Putting the existing contact account links in a map
        Set<Id> existingContactIds = new Set<Id>();
        for (Contact con : contactsToUpsert) {
            if (con.Id != null) existingContactIds.add(con.Id);
        }
        Map<Id, Id> currentAccountIdByContactId = new Map<Id, Id>();
        if (!existingContactIds.isEmpty()) {
            for (Contact c : [
                SELECT Id, AccountId FROM Contact
                WHERE Id IN :existingContactIds WITH USER_MODE
            ]) {
            currentAccountIdByContactId.put(c.Id, c.AccountId);
            }
        }

        //Getting the account with the same name as the contact last name for each contact
        //Checking if the account with the same name as the contact last name linked to that contact - if yes then continue
        //else link the account to the contact. Add such contacts to a list for upsert later
        List<Contact> contactsNeedingUpsert = new List<Contact>();
        for (Contact con : contactsToUpsert) {
            Account acc = accountsByName.get(con.LastName);
            if (acc == null) continue; // upsertAccount() failed/returned null for this name

            Id currentAccountId = currentAccountIdByContactId.get(con.Id);
            if (currentAccountId == acc.Id) continue; // this contact already correctly linked to an account

            con.AccountId = acc.Id;
            contactsNeedingUpsert.add(con);
        }
            // Upserting only the Contacts that actually changed (newly linked)
            upsert as user contactsNeedingUpsert;

	}

    /**
     * Question 11
     * Insert a list of Leads and then deletes them.
     * @param leadNames The list of Lead names to be inserted.
     */
    public static void insertAndDeleteLeads(List<String> leadNames) {
        List<Lead> leadsToInsert = new List<Lead>();

        //try {
            // Looping through each Lead name
            for (String leadName : leadNames) {
                // Creating a new Lead with the given name
                Lead newLead = new Lead();
                newLead.LastName = leadName;
                newLead.Company = leadName;

                leadsToInsert.add(newLead);
            }

            // Inserting the Leads
            insert as user leadsToInsert;

            // Deleting the Leads
            delete as user leadsToInsert;

        //} catch (DmlException de) {
            // Thrown if either the insert or delete DML operation fails
            //System.debug('Error while inserting/deleting Leads: ' + de.getMessage());

        //} catch (Exception e) {
            // Catch-all for any other unexpected exception
            // (e.g., leadNames being null, causing a failure in the for loop)
            //System.debug('Unexpected error in insertAndDeleteLeads: ' + e.getMessage());
        //}
    }


    /**
     * Question 12
     * Dynamically create the number of cases and relate it to the accountId, then deletes them.
     * @param accountId The account for which the cases will be created and then deleted.
     * @param numOfCases The number of cases to create.
     */
    public static void createAndDeleteCases(String accountId, Integer numOfCases) {
        // Checking if Account Id is null/blank
        if (String.isBlank(accountId)) {
            //System.debug('accountId is null or blank.');
            return;
        }

        // Checking if Account Id exists
        List<Account> matchingAccounts = [SELECT Id FROM Account WHERE Id = :accountId WITH USER_MODE LIMIT 1];
        if (matchingAccounts.isEmpty()) {
            //System.debug('No Account found for Id: ' + accountId);
            return;
        }

        List<Case> casesToInsert = new List<Case>();

        //try {
            for (Integer i = 0; i < numOfCases; i++) {
                Case newCase = new Case();
                newCase.AccountId = accountId;
                casesToInsert.add(newCase);
            }

            insert as user casesToInsert;
            delete as user casesToInsert;

        //} catch (DmlException de) {
            //System.debug('Error while inserting or deleting Cases: ' + de.getMessage());

        //} catch (Exception e) {
            //System.debug('Unexpected error in createAndDeleteCases: ' + e.getMessage());
        //}

    }
}