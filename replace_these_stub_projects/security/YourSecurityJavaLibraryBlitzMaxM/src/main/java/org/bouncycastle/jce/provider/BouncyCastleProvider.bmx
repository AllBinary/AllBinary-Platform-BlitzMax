' Generated Code Do Not Modify
' package org.bouncycastle.jce.provider
' juses Provider

Type BouncyCastleProvider Extends Provider
    

    Method jinit_BouncyCastleProvider:BouncyCastleProvider()
        Self.jinit_Provider(BouncyCastleProvider_S.jc().PROVIDER_NAME, 1.41:Double, BouncyCastleProvider_S.jc().info)
        Return Self
    End Method
    

    Method setParameter(parameterName:String, parameter:Object)
    End Method
End Type

Type BouncyCastleProvider_S
    Global jinst:BouncyCastleProvider_S
    Field info:String
    Field PROVIDER_NAME:String

    Function jc:BouncyCastleProvider_S()
        If jinst = Null Then
            jinst = New BouncyCastleProvider_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.info = "BouncyCastle Security Provider v1.41"
        Self.PROVIDER_NAME = "BC"
    End Method
End Type

