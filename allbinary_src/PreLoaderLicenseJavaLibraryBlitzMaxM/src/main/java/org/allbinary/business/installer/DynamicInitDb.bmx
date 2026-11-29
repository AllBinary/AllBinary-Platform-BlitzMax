' Generated Code Do Not Modify
' package org.allbinary.business.installer
' juses InitDb InitDbHelperFactory AbeClientInformationInterface LicensingException DatabaseConnectionInfoInterface

Type DynamicInitDb Extends InitDb
    

    Method jinit_DynamicInitDb:DynamicInitDb(abeClientInformation:AbeClientInformationInterface)
        Self.jinit_InitDb()
        Self.setHelper(InitDbHelperFactory_S.getInstance(abeClientInformation))
        Return Self
    End Method
    

    Method jinit_DynamicInitDb:DynamicInitDb(abeClientInformation:AbeClientInformationInterface, databaseConnectionInfoInterface_l:DatabaseConnectionInfoInterface)
        Self.jinit_InitDb()
        Self.setHelper(InitDbHelperFactory_S.getInstance(abeClientInformation, databaseConnectionInfoInterface_l))
        Return Self
    End Method
End Type

Type DynamicInitDb_S
    Global jinst:DynamicInitDb_S

    Function jc:DynamicInitDb_S()
        If jinst = Null Then
            jinst = New DynamicInitDb_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

