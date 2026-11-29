' Generated Code Do Not Modify
' package org.allbinary.business.init.db
' juses DatabaseConnectionInfoInterface AbeFactory AbeClientInformationInterface LicensingException

Type InitDbHelperFactory Extends JObject
    

    Method jinit_InitDbHelperFactory:InitDbHelperFactory()
        Return Self
    End Method
End Type

Type InitDbHelperFactory_S
    Global jinst:InitDbHelperFactory_S
    Field CLASSNAME:String

    Function jc:InitDbHelperFactory_S()
        If jinst = Null Then
            jinst = New InitDbHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "org.allbinary.business.installer.InitDbCrypted"
    End Method
    

    Function getInstance:Object(abeClientInformation:AbeClientInformationInterface, databaseConnectionInfoInterface_l:DatabaseConnectionInfoInterface)
        Local params:Object[] = New Object[1]
        Local classes:String[] = New String[1]
        classes[0] = "DatabaseConnectionInfoInterface"
        params[0] = databaseConnectionInfoInterface_l
        Local anyType:Object = AbeFactory_S.getInstance().getInstance(abeClientInformation, InitDbHelperFactory_S.jc().CLASSNAME, classes, params)
        Return anyType
    End Function
    

    Function getInstance:Object(abeClientInformation:AbeClientInformationInterface)
        Local anyType:Object = AbeFactory_S.getInstance().getInstance(abeClientInformation, InitDbHelperFactory_S.jc().CLASSNAME, Null, Null)
        Return anyType
    End Function
End Type

