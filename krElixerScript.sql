USE al_hmg73427;

SELECT * FROM krElixerClientList;

SELECT * FROM krElixerEmpList;

SELECT * FROM krElixerInteraction;

SELECT * FROM krElixerEmpList 
JOIN krElixerInteraction 
ON krElixerInteraction.EmployeeID=krElixerEmpList.EmployeeID 
JOIN krElixerClientList ON krElixerClientList.LeadCompany=krElixerInteraction.LeadCompany;

#--------Procedure Calls--------

#Finds all of the locations employees are based out of and how many employees are at each
CALL numEmployeesPerLocation;

#Finds all of the lead companies in the location inputed
CALL clientLocation('Charlotte');

#Finds all of the employees in the location inputed
CALL empLocation('Atlanta');

#Displays all of the projects in progress
CALL GetInProgressInteractions;

#Finds every lead company and the employee working with them based on their location
CALL pairingsPerLocation ('Atlanta', @LeadCompany, @Location);

#Narrows the search to a singular employee and who they are working for
CALL FindEmployeeInteractionByName('Amanda Clark', @LeadCompany, @InteractionStatus);

#Updates the interactions table based on the interactionID, the employeeID, the Lead Company, and the status of their project together
CALL UpdateInteractionStatus(1,'1','Afflack', 'In Progress');

