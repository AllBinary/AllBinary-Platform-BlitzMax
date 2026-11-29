' Generated Code Do Not Modify
' package org.allbinary.thirdparty.store
' juses NoThirdPartyStore ThirdPartyStore

Type ThirdPartyStoreFactory Extends JObject
    

    Method jinit_ThirdPartyStoreFactory:ThirdPartyStoreFactory()
        Return Self
    End Method
End Type

Type ThirdPartyStoreFactory_S
    Global jinst:ThirdPartyStoreFactory_S
    Field instance:NoThirdPartyStore

    Function jc:ThirdPartyStoreFactory_S()
        If jinst = Null Then
            jinst = New ThirdPartyStoreFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NoThirdPartyStore.jinit_NoThirdPartyStore()
    End Method
    

    Function getInstance:ThirdPartyStore()
        Return ThirdPartyStoreFactory_S.jc().instance
    End Function
End Type

