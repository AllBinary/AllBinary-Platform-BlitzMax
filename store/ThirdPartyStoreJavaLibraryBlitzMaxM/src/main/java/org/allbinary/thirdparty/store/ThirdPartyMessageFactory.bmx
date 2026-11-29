' Generated Code Do Not Modify
' package org.allbinary.thirdparty.store
' juses

Type ThirdPartyMessageFactory Extends JObject
    Field AUTHORIZED:String
    Field NOT_AUTHORIZED:String
    Field LINKAGE_ERROR:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ThirdPartyMessageFactory()
        Self.AUTHORIZED = "Authorized"
        Self.NOT_AUTHORIZED = "Not Authorized"
        Self.LINKAGE_ERROR = "Linkage Error"
    End Method

    Method jinit_ThirdPartyMessageFactory:ThirdPartyMessageFactory()
        Self.jfields_ThirdPartyMessageFactory()
        Return Self
    End Method
End Type

Type ThirdPartyMessageFactory_S
    Global jinst:ThirdPartyMessageFactory_S
    Field instance:ThirdPartyMessageFactory

    Function jc:ThirdPartyMessageFactory_S()
        If jinst = Null Then
            jinst = New ThirdPartyMessageFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ThirdPartyMessageFactory.jinit_ThirdPartyMessageFactory()
    End Method
    

    Function getInstance:ThirdPartyMessageFactory()
        Return ThirdPartyMessageFactory_S.jc().instance
    End Function
End Type

