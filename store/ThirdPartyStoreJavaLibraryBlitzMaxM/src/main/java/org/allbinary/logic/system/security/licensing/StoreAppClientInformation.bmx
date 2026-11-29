' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses AbeClientInformation LongArrayIdentifierInterface

Type StoreAppClientInformation Extends AbeClientInformation Implements LongArrayIdentifierInterface
    Field longArrayIdentifier_StoreAppClientInformation:Long[]
    

    Method jinit_StoreAppClientInformation:StoreAppClientInformation(name:String, version:String, specialName:String, shortName:String, longArrayIdentifier:Long[])
        Self.jinit_AbeClientInformation(name, version, specialName, shortName)
        Self.longArrayIdentifier_StoreAppClientInformation = longArrayIdentifier
        Return Self
    End Method
    

    Method getLongArrayIdentifier:Long[]()
        Return Self.longArrayIdentifier_StoreAppClientInformation
    End Method
End Type

Type StoreAppClientInformation_S
    Global jinst:StoreAppClientInformation_S

    Function jc:StoreAppClientInformation_S()
        If jinst = Null Then
            jinst = New StoreAppClientInformation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

