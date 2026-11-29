' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.types
' juses AuthorizationType

Type AuthorizationTypeFactory Extends JObject
    Field NONE:AuthorizationType
    Field VOICE:AuthorizationType
    Field RETINAL:AuthorizationType
    Field IMAGE:AuthorizationType
    Field DNA:AuthorizationType
    Field PRINT:AuthorizationType
    Field CHIP:AuthorizationType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AuthorizationTypeFactory()
        Self.NONE = New AuthorizationType.jinit_AuthorizationType("None")
        Self.VOICE = New AuthorizationType.jinit_AuthorizationType("Voice")
        Self.RETINAL = New AuthorizationType.jinit_AuthorizationType("Retinal")
        Self.IMAGE = New AuthorizationType.jinit_AuthorizationType("Image")
        Self.DNA = New AuthorizationType.jinit_AuthorizationType("DNA")
        Self.PRINT = New AuthorizationType.jinit_AuthorizationType("Print")
        Self.CHIP = New AuthorizationType.jinit_AuthorizationType("Chip")
    End Method

    Method jinit_AuthorizationTypeFactory:AuthorizationTypeFactory()
        Self.jfields_AuthorizationTypeFactory()
        Return Self
    End Method
End Type

Type AuthorizationTypeFactory_S
    Global jinst:AuthorizationTypeFactory_S
    Field instance:AuthorizationTypeFactory

    Function jc:AuthorizationTypeFactory_S()
        If jinst = Null Then
            jinst = New AuthorizationTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AuthorizationTypeFactory.jinit_AuthorizationTypeFactory()
    End Method
    

    Function getInstance:AuthorizationTypeFactory()
        Return AuthorizationTypeFactory_S.jc().instance
    End Function
End Type

