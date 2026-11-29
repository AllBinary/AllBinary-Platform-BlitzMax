' Generated Code Do Not Modify
' package org.allbinary.thirdparty.store
' juses ThirdPartyStore StringUtil AbeClientInformationInterface

Type NoThirdPartyStore Extends ThirdPartyStore
    

    Method jinit_NoThirdPartyStore:NoThirdPartyStore()
        Self.jinit_ThirdPartyStore(StringUtil_S.getInstance().EMPTY_STRING)
        Return Self
    End Method
    

    Method authorize(clientInformationInterface:AbeClientInformationInterface)
        Self.setAuthorized(True)
    End Method
End Type

Type NoThirdPartyStore_S
    Global jinst:NoThirdPartyStore_S

    Function jc:NoThirdPartyStore_S()
        If jinst = Null Then
            jinst = New NoThirdPartyStore_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

