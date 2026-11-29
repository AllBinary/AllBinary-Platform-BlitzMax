' Generated Code Do Not Modify
' package org.allbinary.thirdparty.store
' juses AbeClientInformationInterface

Type ThirdPartyStore Extends JObject
    Field authorized_ThirdPartyStore:Int
    Field name_ThirdPartyStore:String
    

    Method jinit_ThirdPartyStore:ThirdPartyStore(name:String)
        Self.name_ThirdPartyStore = name
        Return Self
    End Method
    

    Method authorize(clientInformationInterface:AbeClientInformationInterface)
    End Method
    

    Method isAuthorized:Int()
        Return Self.authorized_ThirdPartyStore
    End Method
    

    Method setAuthorized(authorized:Int)
        Self.authorized_ThirdPartyStore = authorized
    End Method
    

    Method getName:String()
        Return Self.name_ThirdPartyStore
    End Method
End Type

Type ThirdPartyStore_S
    Global jinst:ThirdPartyStore_S

    Function jc:ThirdPartyStore_S()
        If jinst = Null Then
            jinst = New ThirdPartyStore_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

