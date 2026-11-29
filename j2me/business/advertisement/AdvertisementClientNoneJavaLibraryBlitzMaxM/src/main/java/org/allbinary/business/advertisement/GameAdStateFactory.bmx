' Generated Code Do Not Modify
' package org.allbinary.business.advertisement
' juses GameAdStateFactoryInterface GameAdState AppNameLicensingAdConfiguration GameAdStateBase SoftwareInformation Exception

Type GameAdStateFactory Extends JObject Implements GameAdStateFactoryInterface
    Field gameAdStateArray_GameAdStateFactory:GameAdState[]
    Field gameAdState_GameAdStateFactory_t:GameAdState

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameAdStateFactory()
        Self.gameAdStateArray_GameAdStateFactory = [GameAdState(New GameAdState.jinit_GameAdState(New AppNameLicensingAdConfiguration.jinit_AppNameLicensingAdConfiguration()))]
        Self.gameAdState_GameAdStateFactory_t = Self.gameAdStateArray_GameAdStateFactory[0]
    End Method

    Method jinit_GameAdStateFactory:GameAdStateFactory()
        Self.jfields_GameAdStateFactory()
        Return Self
    End Method
    

    Method getCurrentInstance:GameAdState()
        Return Self.gameAdState_GameAdStateFactory_t
    End Method
    

    Method getInstanceForApp:GameAdStateBase(softwareInformation_l:SoftwareInformation)
        Self.gameAdState_GameAdStateFactory_t = Self.gameAdStateArray_GameAdStateFactory[0]
        Return Self.gameAdStateArray_GameAdStateFactory[0]
    End Method
    

    Method isEnabled:Int()
        Return False
    End Method
End Type

Type GameAdStateFactory_S
    Global jinst:GameAdStateFactory_S
    Field instance:GameAdStateFactory

    Function jc:GameAdStateFactory_S()
        If jinst = Null Then
            jinst = New GameAdStateFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameAdStateFactory.jinit_GameAdStateFactory()
    End Method
    

    Function getInstance:GameAdStateFactory()
        Return GameAdStateFactory_S.jc().instance
    End Function
End Type

