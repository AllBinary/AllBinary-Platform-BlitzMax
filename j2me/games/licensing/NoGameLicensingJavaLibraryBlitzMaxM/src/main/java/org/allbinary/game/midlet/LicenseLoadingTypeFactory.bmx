' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses LicenseLoadingType

Type LicenseLoadingTypeFactory Extends JObject
    Field INITIAL_LOADING:LicenseLoadingType
    Field GAME_START:LicenseLoadingType
    Field LOGIN:LicenseLoadingType
    Field OTHER:LicenseLoadingType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LicenseLoadingTypeFactory()
        Self.INITIAL_LOADING = New LicenseLoadingType.jinit_LicenseLoadingType("Initial Loading")
        Self.GAME_START = New LicenseLoadingType.jinit_LicenseLoadingType("Game Start")
        Self.LOGIN = New LicenseLoadingType.jinit_LicenseLoadingType("Login")
        Self.OTHER = New LicenseLoadingType.jinit_LicenseLoadingType("Other/Usually The First Non Demo Level")
    End Method

    Method jinit_LicenseLoadingTypeFactory:LicenseLoadingTypeFactory()
        Self.jfields_LicenseLoadingTypeFactory()
        Return Self
    End Method
End Type

Type LicenseLoadingTypeFactory_S
    Global jinst:LicenseLoadingTypeFactory_S
    Field instance:LicenseLoadingTypeFactory

    Function jc:LicenseLoadingTypeFactory_S()
        If jinst = Null Then
            jinst = New LicenseLoadingTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LicenseLoadingTypeFactory.jinit_LicenseLoadingTypeFactory()
    End Method
    

    Function getIntance:LicenseLoadingTypeFactory()
        Return LicenseLoadingTypeFactory_S.jc().instance
    End Function
End Type

