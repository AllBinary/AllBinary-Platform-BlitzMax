' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses LogUtil PersistentInputMapping MotionLaptopGameInputMapping CommonStrings Exception

Type PlatformInputMappingFactory Extends JObject
    Field logUtil_t:LogUtil
    Field inputToGameKeyMapping_PlatformInputMappingFactory:PersistentInputMapping

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PlatformInputMappingFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.inputToGameKeyMapping_PlatformInputMappingFactory = PersistentInputMapping_S.getNullInstance()
    End Method

    Method jinit_PlatformInputMappingFactory:PlatformInputMappingFactory()
        Self.jfields_PlatformInputMappingFactory()
        Return Self
    End Method
    

    Method getPersistentInputMappingInstance:PersistentInputMapping()
        Try
            If Self.inputToGameKeyMapping_PlatformInputMappingFactory = PersistentInputMapping_S.getNullInstance() Then
                Self.inputToGameKeyMapping_PlatformInputMappingFactory = New MotionLaptopGameInputMapping.jinit_MotionLaptopGameInputMapping()
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.GET_INSTANCE, e)
        End Try
        Return Self.inputToGameKeyMapping_PlatformInputMappingFactory
    End Method
End Type

Type PlatformInputMappingFactory_S
    Global jinst:PlatformInputMappingFactory_S
    Field instance:PlatformInputMappingFactory

    Function jc:PlatformInputMappingFactory_S()
        If jinst = Null Then
            jinst = New PlatformInputMappingFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PlatformInputMappingFactory.jinit_PlatformInputMappingFactory()
    End Method
    

    Function getInstance:PlatformInputMappingFactory()
        Return PlatformInputMappingFactory_S.jc().instance
    End Function
End Type

