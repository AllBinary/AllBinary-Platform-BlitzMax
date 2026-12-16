' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses NullUtil LogUtil InputToGameKeyMapping PCKeyFactory GameKeyFactory BasicTouchInputFactory CommonStrings Exception

Type PlatformFormInputMappingFactory Extends JObject
    Field logUtil_t:LogUtil
    Field inputToGameKeyMapping_PlatformFormInputMappingFactory_t:InputToGameKeyMapping

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PlatformFormInputMappingFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.inputToGameKeyMapping_PlatformFormInputMappingFactory_t = InputToGameKeyMapping_S.getNullInstance()
    End Method

    Method jinit_PlatformFormInputMappingFactory:PlatformFormInputMappingFactory()
        Self.jfields_PlatformFormInputMappingFactory()
        Return Self
    End Method
    

    Method getOrCreate:InputToGameKeyMapping()
        Try
            If Self.inputToGameKeyMapping_PlatformFormInputMappingFactory_t = InputToGameKeyMapping_S.getNullInstance() Then
                Local pcKeyFactory_l:PCKeyFactory = PCKeyFactory_S.getInstance()
                Local inputToGameKeyMapping_l:InputToGameKeyMapping = New InputToGameKeyMapping.jinit_InputToGameKeyMapping()
                Local gameKeyFactory_l:GameKeyFactory = GameKeyFactory_S.getInstance()
                Local basicTouchInputFactory_l:BasicTouchInputFactory = BasicTouchInputFactory_S.getInstance()
                inputToGameKeyMapping_l.add(gameKeyFactory_l.UP, pcKeyFactory_l.DPAD_UP)
                inputToGameKeyMapping_l.add(gameKeyFactory_l.DOWN, pcKeyFactory_l.DPAD_DOWN)
                inputToGameKeyMapping_l.add(gameKeyFactory_l.LEFT, pcKeyFactory_l.DPAD_LEFT)
                inputToGameKeyMapping_l.add(gameKeyFactory_l.RIGHT, pcKeyFactory_l.DPAD_RIGHT)
                inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM1, pcKeyFactory_l.ENTER)
                inputToGameKeyMapping_l.add(gameKeyFactory_l.UP, basicTouchInputFactory_l.UP)
                inputToGameKeyMapping_l.add(gameKeyFactory_l.LEFT, basicTouchInputFactory_l.LEFT)
                inputToGameKeyMapping_l.add(gameKeyFactory_l.RIGHT, basicTouchInputFactory_l.RIGHT)
                inputToGameKeyMapping_l.add(gameKeyFactory_l.DOWN, basicTouchInputFactory_l.DOWN)
                Self.inputToGameKeyMapping_PlatformFormInputMappingFactory_t = inputToGameKeyMapping_l
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.GET_INSTANCE, e)
        End Try
        Return Self.inputToGameKeyMapping_PlatformFormInputMappingFactory_t
    End Method
End Type

Type PlatformFormInputMappingFactory_S
    Global jinst:PlatformFormInputMappingFactory_S
    Field instance:Object

    Function jc:PlatformFormInputMappingFactory_S()
        If jinst = Null Then
            jinst = New PlatformFormInputMappingFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:PlatformFormInputMappingFactory()
        If PlatformFormInputMappingFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            PlatformFormInputMappingFactory_S.jc().instance = New PlatformFormInputMappingFactory.jinit_PlatformFormInputMappingFactory()
        End If
        Return PlatformFormInputMappingFactory(PlatformFormInputMappingFactory_S.jc().instance)
    End Function
End Type

